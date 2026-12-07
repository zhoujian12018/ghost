import threading


def concurrent_write_to_doris(data_list, url, num_threads):
    threads = []
    for i in range(num_threads):
        start = i * len(data_list) // num_threads
        end = (i + 1) * len(data_list) // num_threads
        thread_data = data_list[start:end]
        thread = threading.Thread(target=lambda d: [write_to_doris(item, url) for item in d], args=(thread_data,))
        threads.append(thread)
        thread.start()

    for thread in threads:
        thread.join()