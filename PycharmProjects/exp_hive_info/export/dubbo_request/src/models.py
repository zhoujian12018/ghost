from typing import List, Optional
from pydantic import BaseModel

class RelationField(BaseModel):
    """扩展字段"""
    field: str
    relationDb: str
    relationTable: str
    relationField: str
    defaultValue: Optional[str] = None
    type: str
    desc: Optional[str] = None

class RelationKey(BaseModel):
    """关联主键"""
    relationDb: str
    relationTable: str
    key: str

class CreateCustRequest(BaseModel):
    """创建客群请求"""
    name: str
    crowdCode: str
    crowdName: Optional[str] = None
    pushIntervalType: int
    pushIntervalList: Optional[List[str]] = None
    executeTime: str
    productNo: str
    sceneNo: str
    sceneName: str
    busiUser: str
    custKey: str
    publicTableRelationTelField: str
    relationFields: List[RelationField]
    relationKeys: List[RelationKey]

class CreateCustResponse(BaseModel):
    """创建客群响应"""
    code: int
    status: bool
    msg: str
    data: str