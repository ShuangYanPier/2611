*** Settings ***
Documentation    Windows系统安全测试套件 - 网络安全相关测试
...              包含开放端口检测、SMB共享安全、网络连接安全等测试用例
...
...              测试类别: 网络安全
...              测试环境: 本地Windows系统

Resource    ${CURDIR}/../resources/keywords.resource
Resource    ${CURDIR}/../resources/variables.resource

*** Test Cases ***
SEC-003_开放端口和服务检测
    [Documentation]    检测系统开放端口和服务
    ...
    ...    前置条件: 系统正常运行
    ...
    ...    测试步骤:
    ...    1. 扫描系统所有监听端口
    ...    2. 识别每个端口对应的服务
    ...    3. 评估是否存在不必要的开放端口
    ...
    ...    预期结果:
    ...    - 仅开放必要的网络端口
    ...    - 所有开放端口的服务均为已知且必要的
    ...    - 未发现高危服务（如Telnet、FTP等）开放
    [Tags]    SEC-003    网络安全    高优先级    高
    ${result}=    开放端口和服务检测
    Log    ${result}
    ${details}=    获取测试结果详细信息    ${result}
    Log    ${details}

SEC-005_SMB文件共享安全检测
    [Documentation]    检测SMB文件共享安全
    ...
    ...    前置条件: 系统正常运行，具备管理员权限
    ...
    ...    测试步骤:
    ...    1. 检查系统是否开放SMB端口（139、445）
    ...    2. 列出所有共享文件夹
    ...    3. 检查共享文件夹的权限配置
    ...    4. 验证SMB协议版本
    ...
    ...    预期结果:
    ...    - 如非必要，SMB端口不应对外暴露
    ...    - 共享文件夹权限配置合理
    ...    - 使用SMB 3.0及以上版本
    ...    - 未发现敏感文件夹共享给所有人
    [Tags]    SEC-005    数据安全    高优先级    高
    ${result}=    SMB文件共享安全检测
    Log    ${result}
    ${details}=    获取测试结果详细信息    ${result}
    Log    ${details}

SEC-007_网络连接安全检测
    [Documentation]    检测网络连接安全
    ...
    ...    前置条件: 系统正常运行，已连接网络
    ...
    ...    测试步骤:
    ...    1. 检查当前网络连接类型（专用/公用）
    ...    2. 验证DNS服务器配置
    ...    3. 检查是否存在可疑的网络连接
    ...
    ...    预期结果:
    ...    - 家庭/工作网络使用专用网络配置
    ...    - DNS服务器配置合理（非恶意DNS）
    ...    - 未发现可疑的外部连接
    [Tags]    SEC-007    网络安全    中优先级    中
    ${result}=    网络连接安全检测
    Log    ${result}
    ${details}=    获取测试结果详细信息    ${result}
    Log    ${details}
