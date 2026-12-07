from typing import Optional
import datetime
import decimal

from sqlalchemy import CHAR, Column, DECIMAL, Date, DateTime, Double, Index, String, TIMESTAMP, Table, Text, text
from sqlalchemy.dialects.mysql import BIGINT, DOUBLE, INTEGER, SMALLINT, TINYINT, VARCHAR
from sqlalchemy.orm import DeclarativeBase, Mapped, mapped_column

class Base(DeclarativeBase):
    pass


class AcctBusinessAccountInfo(Base):
    __tablename__ = 'acct_business_account_info'
    __table_args__ = (
        Index('idx_business_account_number', 'business_account_number'),
        Index('idx_id_number', 'id_number'),
        Index('idx_user_account_id', 'user_account_id'),
        Index('uniq_busi_acct_num', 'business_account_number', unique=True),
        {'comment': '业务账户信息'}
    )

    bt_account_status: Mapped[int] = mapped_column(TINYINT(2), nullable=False, server_default=text("'0'"), comment='白条核心开户状态：0-未开户，1-开户成功，2-开户失败')
    ID: Mapped[int] = mapped_column(BIGINT(11), primary_key=True, comment='主键ID')
    create_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='创建时间')
    modify_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP'), comment='修改时间')
    account_type: Mapped[Optional[str]] = mapped_column(String(16, 'utf8mb4_unicode_ci'), comment='账户类型')
    INITIAL_CREDIT_LIMIT: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='初始授信额度')
    IS_CREDIT_LIMIT: Mapped[Optional[int]] = mapped_column(INTEGER(1), comment='是否额度授信（0：未授信 1：已授信）')
    PRODUCT_TYPE_TWO: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='产品基类编号')
    ACTIVATE_TIME: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='激活时间')
    ACCOUNT_DAY: Mapped[Optional[int]] = mapped_column(INTEGER(2), comment='出账日')
    PAY_POLICY_AMOUNT_EXPIRE_TIME: Mapped[Optional[datetime.datetime]] = mapped_column(TIMESTAMP, comment='支付保单金额到期时间')
    CREDIT_TIME: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='授信时间')
    BUSINESS_ACCOUNT_STATUS: Mapped[Optional[int]] = mapped_column(INTEGER(1), comment='业务账户状态(0：失效;1：有效;2：冻结)')
    user_account_id: Mapped[Optional[str]] = mapped_column(String(32, 'utf8mb4_unicode_ci'), comment='会员号')
    MERCHANT_NO: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='商户编号')
    CREATE_TIME: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='创建时间')
    identity_type: Mapped[Optional[str]] = mapped_column(String(16, 'utf8mb4_unicode_ci'), comment='证件类型')
    ACTIVABLE_DATE: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='可激活日期')
    busi_code: Mapped[Optional[str]] = mapped_column(String(32, 'utf8mb4_unicode_ci'), comment='业务编码')
    ADJUEST_ACTIVABLE_DATE: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='调额可激活时间')
    REPAYMENT_DAY: Mapped[Optional[int]] = mapped_column(INTEGER(2), comment='还款日')
    BUSINESS_ID: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='业务ID（产品大类）')
    id_number: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='证件号码')
    CHANNEL_ID: Mapped[Optional[int]] = mapped_column(BIGINT(11), comment='渠道ID')
    business_account_number: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='业务账户编号')
    ITEM_ID: Mapped[Optional[int]] = mapped_column(BIGINT(11), comment='项目ID')
    IS_ACTIVATE_LIMIT: Mapped[Optional[int]] = mapped_column(INTEGER(1), comment='是否额度激活（0：未激活 1：已激活）')
    UPDATE_TIME: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='更新时间')
    AVAILABLE_LIMIT: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 0), comment='可用额度')
    EX_INFO: Mapped[Optional[str]] = mapped_column(String(4000, 'utf8mb4_unicode_ci'), comment='扩展信息')
    PAY_POLICY_AMOUNT_TIME: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='支付保单金额时间')
    PAY_POLICY_AMOUNT: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='支付保单金额')
    BORROWER_ID: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='借款人ID（核心客户ID）')
    loan_activable_date: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, server_default=text('CURRENT_TIMESTAMP'), comment='下次可用信日期')
    risk_irr: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='风控灵活定价利率')
    IS_PAY_POLICY_AMOUNT: Mapped[Optional[int]] = mapped_column(INTEGER(1), comment='是否支付保单金额（0：未支付 1：已支付）')
    create_userid: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='创建人ID')
    modify_userid: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='修改人ID')


class AcctLoanApplyInfo(Base):
    __tablename__ = 'acct_loan_apply_info'
    __table_args__ = (
        Index('idx_USER_ACCOUNT_ID', 'USER_ACCOUNT_ID'),
        Index('idx_booked_bill_id', 'BOOKED_BILL_ID'),
        Index('idx_busi_code_creation_time', 'busi_code', 'CREATION_TIME'),
        Index('idx_creation_time', 'CREATION_TIME'),
        Index('uniq_loan_apply_no', 'LOAN_APPLY_NO', unique=True),
        Index('uniq_merchantNo_orderNo', 'LOAN_ORDER_NO', 'merchant_no', unique=True)
    )

    CREATION_TIME: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='创建日期')
    PID: Mapped[int] = mapped_column(BIGINT(20), primary_key=True, comment='物理主键')
    UPDATE_TIME: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text("'0000-00-00 00:00:00'"), comment='更新日期')
    abs_build_date: Mapped[Optional[datetime.datetime]] = mapped_column(TIMESTAMP, comment='成立日')
    abs_contract_no: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='转让合同批次号')
    completion_time: Mapped[Optional[datetime.datetime]] = mapped_column(TIMESTAMP, comment='申请完成时间')
    LOAN_START_DATE: Mapped[Optional[datetime.date]] = mapped_column(Date, comment='借款开始日期')
    pay_reservation_id: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='预订单业务id')
    RISK_ID: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='风控识别号')
    CALLBACK_TOPIC: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='回调地址')
    LOAN_NO: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='贷款号')
    REPAYMENT_WAY: Mapped[Optional[str]] = mapped_column(String(20, 'utf8mb4_unicode_ci'), comment='还款方式')
    risk_msg: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='风控提示语')
    abs_buyback_account_no: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='回购账号')
    inner_trade_third_callback_addr: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='内部动账三方回调地址')
    UUID: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='UUID')
    busi_code: Mapped[Optional[str]] = mapped_column(String(32, 'utf8mb4_unicode_ci'), comment='业务编码')
    USER_ACCOUNT_NAME: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='账户名称')
    IN_TRADE_NO: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='资金交易平台订单编号')
    merchant_no: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='商户号')
    goods_name: Mapped[Optional[str]] = mapped_column(String(50, 'utf8mb4_unicode_ci'), comment='商品名称')
    abs_buyback_date: Mapped[Optional[datetime.datetime]] = mapped_column(TIMESTAMP, comment='回购日')
    ACCOUNTING_ID: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='账务ID')
    BUSINESS_ACCOUNT: Mapped[Optional[int]] = mapped_column(BIGINT(11), comment='业务账户')
    PAY_SERIAL_NUMBER: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='支付流水号')
    abs_selled_date: Mapped[Optional[datetime.datetime]] = mapped_column(TIMESTAMP, comment='转让日')
    trusted_code: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='ABS产品代码')
    LOAN_ORDER_NO: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='借款订单编号（API 层传递）')
    LOAN_PURPOSE: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='贷款用途')
    source_application_type: Mapped[Optional[str]] = mapped_column(String(2, 'utf8mb4_unicode_ci'), comment='来源应用类型：1,订单服务 2,综合信贷服务')
    EXTENSION_FIELD_FOUR: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='备用字段4')
    multi_core_support: Mapped[Optional[str]] = mapped_column(String(1, 'utf8mb4_unicode_ci'), comment='是否支持双核心(0-不支持，1-支持)')
    FIRST_REPAYMENT_DATE: Mapped[Optional[datetime.date]] = mapped_column(Date, comment='首次还款日')
    EXTENSION_FIELD_TWO: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='备用字段2')
    EXTENSION_FIELD_FIVE: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='备用字段5')
    PERIOD: Mapped[Optional[int]] = mapped_column(INTEGER(11), comment='期数')
    PRODUCT_TYPE_THREE: Mapped[Optional[str]] = mapped_column(String(32, 'utf8mb4_unicode_ci'), comment='产品小类')
    error_code: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='错误编码')
    account_channel: Mapped[Optional[str]] = mapped_column(String(128, 'utf8mb4_unicode_ci'), comment='核算渠道 1：银行核心，2：富条核心，空：银行核心')
    REPAY_DAY: Mapped[Optional[int]] = mapped_column(INTEGER(11), comment='还款日')
    DD_NO: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='发放号')
    inner_trade_callback_addr: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='内部动账回调地址')
    loan_subtype: Mapped[Optional[str]] = mapped_column(String(10, 'utf8mb4_unicode_ci'), comment='贷款子类型')
    farm_loan_type: Mapped[Optional[str]] = mapped_column(String(2, 'utf8mb4_unicode_ci'), comment='支农贷款类型  E1-农田基本建设贷款、E2-农产品加工贷款、E3-农业生产资料制造贷款、E4-农产品出口贷款、E5-其他农用物资和农副产品流通贷款、E6-农业科技贷款、E7-农村基础设施建设贷款')
    pay_confirm_id: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='放款业务id')
    IRR: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 6), comment='年利率')
    ORDER_NO: Mapped[Optional[str]] = mapped_column(String(128, 'utf8mb4_unicode_ci'), comment='额度订单编号')
    industry: Mapped[Optional[str]] = mapped_column(String(8, 'utf8mb4_unicode_ci'), comment='贷款投向行业')
    LOAN_APPLY_NO: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='借款申请编号')
    PRODUCT_TYPE_TWO: Mapped[Optional[str]] = mapped_column(String(32, 'utf8mb4_unicode_ci'), comment='产品基类')
    loan_type: Mapped[Optional[str]] = mapped_column(String(10, 'utf8mb4_unicode_ci'), comment='贷款类型')
    LOAN_AMOUNT: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='贷款金额')
    notify_third_addr: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='第三方通知地址')
    EXTENSION_FIELD_ONE: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='备用字段1')
    operatetion_type: Mapped[Optional[str]] = mapped_column(String(2, 'utf8mb4_unicode_ci'), comment='ABS状态(1-打标，2-撤标，3-转让，4-回购,5-成立')
    abs_out_account_no: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='转让账号')
    send_status: Mapped[Optional[str]] = mapped_column(String(1, 'utf8mb4_unicode_ci'), server_default=text("'0'"), comment='发送状态 0-未发送,1-已发送')
    pay_appl_id: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='用款申请业务id')
    is_farmer: Mapped[Optional[str]] = mapped_column(String(1, 'utf8mb4_unicode_ci'), comment='是否农户 Y-是、N-否')
    loan_mark: Mapped[Optional[str]] = mapped_column(String(1, 'utf8mb4_unicode_ci'), comment='是否出表业务 0-否，1-是')
    REMARK: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'))
    OA_TYPE: Mapped[Optional[int]] = mapped_column(INTEGER(11), comment='审批类型（无审批、受托审批）')
    is_trilateral: Mapped[Optional[str]] = mapped_column(String(1, 'utf8mb4_unicode_ci'), comment='是否联合贷款 0-否，1-是')
    USER_ACCOUNT_ID: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='账户ID')
    CURRENCY: Mapped[Optional[str]] = mapped_column(String(10, 'utf8mb4_unicode_ci'), comment='币种')
    error_msg: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='错误信息')
    file_ext_info: Mapped[Optional[str]] = mapped_column(String(8000, 'utf8mb4_unicode_ci'), comment='文件扩展信息')
    BOOKED_BILL_ID: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='账单编号')
    abs_pack_date: Mapped[Optional[datetime.datetime]] = mapped_column(TIMESTAMP, comment='封包日')
    ORDER_TYPE: Mapped[Optional[int]] = mapped_column(INTEGER(11), comment='订单类型')
    PRODUCT_TYPE_ONE: Mapped[Optional[str]] = mapped_column(String(32, 'utf8mb4_unicode_ci'), comment='产品大类')
    LOAN_END_DATE: Mapped[Optional[datetime.date]] = mapped_column(Date, comment='借款截止日期')
    EXTENSION_FIELD_THREE: Mapped[Optional[str]] = mapped_column(String(255, 'utf8mb4_unicode_ci'), comment='备用字段3')
    callback_type: Mapped[Optional[str]] = mapped_column(String(2, 'utf8mb4_unicode_ci'), comment='回调类型：1,mq 2,dubbo 3,http')
    extra_info: Mapped[Optional[str]] = mapped_column(String(2, 'utf8mb4_unicode_ci'), comment='借款附加信息')
    HAND_AMOUNT: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='到手金额')
    confirm_flag: Mapped[Optional[str]] = mapped_column(String(1, 'utf8mb4_unicode_ci'), comment='直接调用确认接口标识 1:直接调用确认接口')
    LOAN_STATUS: Mapped[Optional[int]] = mapped_column(INTEGER(11), comment='借款状态（已申请、审批中、已审批拒绝、资料修改、放款中、已放款、放款失败）')
    LOAN_APPLY_DATE: Mapped[Optional[datetime.date]] = mapped_column(Date, comment='借款申请时间')
    abs_unpack_date: Mapped[Optional[datetime.datetime]] = mapped_column(TIMESTAMP, comment='撤包日')
    is_farming: Mapped[Optional[str]] = mapped_column(String(1, 'utf8mb4_unicode_ci'), comment='支农贷款标志 Y-是、N-否')


class AcctRepayBill4L(Base):
    __tablename__ = 'acct_repay_bill_4_l'
    __table_args__ = (
        Index('idx_gmt_create', 'gmt_create'),
        Index('idx_loan_bill_id', 'loan_bill_id'),
        Index('uniq_repay_bill_id', 'repay_bill_id', unique=True),
        {'comment': '还款单据（贷款核心）'}
    )

    repay_date: Mapped[datetime.date] = mapped_column(Date, nullable=False, comment='还款日期（业务日期）')
    gmt_create: Mapped[datetime.datetime] = mapped_column(DateTime, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='创建时间')
    in_request_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='内部请求编号')
    repay_bill_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='还款单据编号（业务主键）')
    product_classify_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='产品大类编号')
    after_loan_status: Mapped[int] = mapped_column(TINYINT(4), nullable=False, comment='还款后贷款状态（1：还款中；2：已逾期；3：已结清；4：已终止）')
    repay_mode: Mapped[int] = mapped_column(TINYINT(4), nullable=False, comment='还款模式（1：正常还款；2：逾期还款；3：部分还款；4：提前结清；5：自由还款）')
    borrower_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='借款人编号')
    repay_order_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='还款订单编号')
    product_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='产品编号')
    return_mark: Mapped[int] = mapped_column(TINYINT(1), nullable=False, comment='退回标识（0(f)：未形成退回单据；1(t)：未形成退回单据）')
    id: Mapped[int] = mapped_column(BIGINT(20), primary_key=True, comment='序号（物理主键）')
    loan_bill_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='贷款单据编号')
    before_loan_status: Mapped[int] = mapped_column(TINYINT(4), nullable=False, comment='还款前贷款状态（1：还款中；2：已逾期；3：已结清；4：已终止）')
    repay_way: Mapped[int] = mapped_column(TINYINT(4), nullable=False, comment='还款方式（1：主动还款；2：自动代扣；3：线下还款）')
    overflow_amt: Mapped[decimal.Decimal] = mapped_column(DECIMAL(16, 4), nullable=False, comment='还款溢出金额')
    offset_amt: Mapped[decimal.Decimal] = mapped_column(DECIMAL(16, 4), nullable=False, comment='还款冲抵金额')
    repay_amt: Mapped[decimal.Decimal] = mapped_column(DECIMAL(16, 4), nullable=False, comment='还款金额')
    write_off_status: Mapped[Optional[int]] = mapped_column(TINYINT(4), server_default=text("'0'"), comment='0:正常,1:已核销')
    product_classify_name: Mapped[Optional[str]] = mapped_column(String(255), comment='产品大类名称')
    BANK_CARD_ID: Mapped[Optional[str]] = mapped_column(String(32), comment='银行卡卡号')
    product_base_name: Mapped[Optional[str]] = mapped_column(String(255), comment='产品基类名称')
    receipt_type: Mapped[Optional[str]] = mapped_column(String(1), comment='回收类型1、正常回收；2、担保代偿')
    bank_card_phone: Mapped[Optional[str]] = mapped_column(String(18), comment='银行卡手机号')
    borrower_name: Mapped[Optional[str]] = mapped_column(String(255), comment='借款人姓名')
    own_repay_type: Mapped[Optional[int]] = mapped_column(TINYINT(4), comment='自由还款类型（1：按还款金额；2：按还款科目；3：退款）')
    product_base_id: Mapped[Optional[str]] = mapped_column(String(64), comment='产品基类编号')
    bank_name: Mapped[Optional[str]] = mapped_column(String(100), comment='银行名称')
    repay_desc: Mapped[Optional[str]] = mapped_column(String(255), comment='还款描述')
    loan_balance: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='贷款余额（贷款剩余未还本金）')
    bank_account_name: Mapped[Optional[str]] = mapped_column(String(100), comment='银行账户名称')
    discount_offset_amt: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='还款贴息冲抵金额')


class AcctRepayBillDetail4L(Base):
    __tablename__ = 'acct_repay_bill_detail_4_l'
    __table_args__ = (
        Index('idx_gmt_create', 'gmt_create'),
        Index('idx_loan_bill_id', 'loan_bill_id'),
        Index('idx_repay_bill_id', 'repay_bill_id'),
        Index('uniq_repay_bill_detail_id', 'repay_bill_detail_id', unique=True),
        {'comment': '还款单据明细（贷款核心）'}
    )

    gmt_create: Mapped[datetime.datetime] = mapped_column(DateTime, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='创建时间')
    repay_subject: Mapped[str] = mapped_column(String(64), nullable=False, comment='还款科目')
    offset_subject_amt: Mapped[decimal.Decimal] = mapped_column(DECIMAL(16, 4), nullable=False, comment='还款冲抵科目金额')
    repay_bill_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='还款单据编号')
    borrower_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='借款人编号')
    id: Mapped[int] = mapped_column(BIGINT(20), primary_key=True, comment='序号（物理主键）')
    repay_bill_detail_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='还款单据明细编号（业务主键）')
    repay_subject_desc: Mapped[str] = mapped_column(String(255), nullable=False, comment='还款科目描述')
    repay_subject_type: Mapped[int] = mapped_column(TINYINT(4), nullable=False, comment='还款科目类型（1：本金类；2：正常费用类；3：逾期费用类；4：部分还款费用；5：提前结清费用）')
    loan_bill_id: Mapped[str] = mapped_column(String(64), nullable=False, comment='贷款单据编号')
    create_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='创建时间')
    modify_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP'), comment='修改时间')
    create_userid: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='创建人ID')
    modify_userid: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='修改人ID')


class AdsAcctLoanUseRh(Base):
    __tablename__ = 'ads_acct_loan_use_rh'
    __table_args__ = (
        Index('uniq_product_no', 'product_no', unique=True),
        {'comment': '授信人行标识金额比例和笔数比例结果表'}
    )

    id: Mapped[int] = mapped_column(BIGINT(18), primary_key=True, comment='主键')
    create_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='创建时间')
    modify_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP'), comment='修改时间')
    product_no: Mapped[str] = mapped_column(String(16, 'utf8mb4_unicode_ci'), nullable=False, comment='产品号')
    success_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text("'0000-00-00 00:00:00'"), comment='成功时间')
    create_userid: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='创建人ID')
    modify_userid: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='修改人ID')
    total: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='用信总笔数')
    rh_total: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='用信使用人行的笔数')
    rh_ratio: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(5, 4), comment='使用人行-笔数比例')
    total_loan_amount: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='用信总金额')
    rh_loan_amount: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='用信使用人行的金额')
    rh_loan_amount_ratio: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(5, 4), comment='使用人行-贷款金额比例')


class AdsCustNotFydIndexRt(Base):
    __tablename__ = 'ads_cust_not_fyd_index_rt'
    __table_args__ = (
        Index('idx_create_date', 'create_date'),
        Index('idx_cust_cert_no', 'cust_cert_no'),
        Index('idx_event_time', 'event_time'),
        Index('idx_modify_date', 'modify_date'),
        Index('uniq_cert_no_md5', 'cust_cert_no_md5', unique=True),
        {'comment': 'ADS-客户非富易贷指标表'}
    )

    id: Mapped[int] = mapped_column(BIGINT(18), primary_key=True, comment='主键')
    cust_cert_no_md5: Mapped[str] = mapped_column(String(32, 'utf8mb4_unicode_ci'), nullable=False, comment='脱敏申请人证件号')
    create_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='创建时间')
    modify_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP'), comment='修改时间')
    sys_opt_time: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='系统操作时间')
    cust_cert_no: Mapped[Optional[str]] = mapped_column(String(64, 'utf8mb4_unicode_ci'), comment='申请人证件号')
    lst_credit_date: Mapped[Optional[str]] = mapped_column(String(20, 'utf8mb4_unicode_ci'), comment='最近一笔授信申请时间')
    lst_credit_prd_name: Mapped[Optional[str]] = mapped_column(String(100, 'utf8mb4_unicode_ci'), comment='最近一笔授信申请产品名称')
    lst_credit_status_desc: Mapped[Optional[str]] = mapped_column(String(50, 'utf8mb4_unicode_ci'), comment='最近一笔授信申请结果')
    lst_apply_date: Mapped[Optional[str]] = mapped_column(String(20, 'utf8mb4_unicode_ci'), comment='最近一笔用信申请时间')
    lst_apply_prd_name: Mapped[Optional[str]] = mapped_column(String(20, 'utf8mb4_unicode_ci'), comment='最近一笔用信申请产品名称')
    lst_apply_status_desc: Mapped[Optional[str]] = mapped_column(String(50, 'utf8mb4_unicode_ci'), comment='最近一笔用信申请结果')
    event_time: Mapped[Optional[datetime.datetime]] = mapped_column(DateTime, comment='事件时间')
    create_userid: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='创建人ID')
    modify_userid: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='修改人ID')


class AlarmPdApprovActTagValue(Base):
    __tablename__ = 'alarm_pd_approv_act_tag_value'
    __table_args__ = {'comment': '项目通过率预警-实时指标值'}

    id: Mapped[int] = mapped_column(INTEGER(11), primary_key=True, comment='主键')
    cal_time: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='事件时间(指标计算落库时间)')
    create_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP'), comment='创建时间')
    modify_date: Mapped[datetime.datetime] = mapped_column(TIMESTAMP, nullable=False, server_default=text('CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP'), comment='修改时间')
    rsk_product_no: Mapped[Optional[str]] = mapped_column(String(32), comment='风控产品编号')
    rsk_product_name: Mapped[Optional[str]] = mapped_column(String(255), comment='风控产品名称')
    tag_value: Mapped[Optional[decimal.Decimal]] = mapped_column(DECIMAL(16, 4), comment='指标值')
    step: Mapped[Optional[int]] = mapped_column(INTEGER(11), comment='步长')
    event_time: Mapped[Optional[int]] = mapped_column(BIGINT(18), comment='事件时间(时间戳)')
    scene_no: Mapped[Optional[str]] = mapped_column(String(64), comment='场景编号')
    scene_type: Mapped[Optional[str]] = mapped_column(String(128), comment='场景大类')
    tag_ch_name: Mapped[Optional[str]] = mapped_column(String(128), comment='指标中文名')
    tag_en_name: Mapped[Optional[str]] = mapped_column(String(64), comment='指标英文名')
    create_user: Mapped[Optional[str]] = mapped_column(String(255), comment='创建人')
    modify_user: Mapped[Optional[str]] = mapped_column(String(255), comment='修改人')


