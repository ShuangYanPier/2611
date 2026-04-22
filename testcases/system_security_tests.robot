*** Settings ***
Documentation    Windows系统安全测试套件 - 系统安全相关测试
...              包含系统补丁更新、自动更新配置、虚拟化安全等测试用例
...
...              测试类别: 系统安全
...              测试环境: 本地Windows系统

Resource    ${CURDIR}/../resources/keywords.resource
Resource    ${CURDIR}/../resources/variables.resource

*** Test Cases ***
SEC-001_系统补丁更新状态检测
    [Documentation]    检测系统补丁更新状态
    ...
    ...    前置条件: 系统正常运行，具备管理员权限
    ...
    ...    测试步骤:
    ...    1. 查看系统已安装的补丁列表
    ...    2. 检查是否安装了最新的安全更新
    ...    3. 验证Windows Update服务状态
    ...
    ...    预期结果:
    ...    - 系统已安装所有关键安全更新
    ...    - Windows Update服务处于运行状态
    ...    - 最近的安全更新安装时间不超过30天
    [Tags]    SEC-001    系统安全    高优先级    严重
    ${result}=    系统补丁更新状态检测
    Log    ${result}
    ${details}=    获取测试结果详细信息    ${result}
    Log    ${details}

SEC-002_Windows防火墙配置检测
    [Documentation]    检测Windows防火墙配置
    ...
    ...    前置条件: 系统正常运行，具备管理员权限
    ...
    ...    测试步骤:
    ...    1. 检查Windows防火墙服务状态
    ...    2. 验证各网络配置文件（域、专用、公用）的防火墙状态
    ...    3. 检查防火墙规则配置
    ...
    ...    预期结果:
    ...    - Windows防火墙服务处于运行状态
    ...    - 所有网络配置文件的防火墙均已启用
    ...    - 未发现过于宽松的防火墙规则
    [Tags]    SEC-002    网络安全    高优先级    高
    ${result}=    Windows防火墙配置检测
    Log    ${result}
    ${details}=    获取测试结果详细信息    ${result}
    Log    ${details}

SEC-006_自动更新配置检测
    [Documentation]    检测Windows自动更新配置
    ...
    ...    前置条件: 系统正常运行
    ...
    ...    测试步骤:
    ...    1. 检查Windows自动更新配置
    ...    2. 验证更新下载和安装设置
    ...    3. 检查是否配置了延迟更新
    ...
    ...    预期结果:
    ...    - 自动更新已启用
    ...    - 更新设置为自动下载并安装
    ...    - 未配置过长的延迟更新
    [Tags]    SEC-006    系统安全    中优先级    中
    ${result}=    自动更新配置检测
    Log    ${result}
    ${details}=    获取测试结果详细信息    ${result}
    Log    ${details}

SEC-010_基于虚拟化的安全性检测
    [Documentation]    检测基于虚拟化的安全性(VBS)
    ...
    ...    前置条件: 系统为Windows 10/11，支持虚拟化
    ...
    ...    测试步骤:
    ...    1. 检查基于虚拟化的安全性状态
    ...    2. 验证内存完整性（HVCI）状态
    ...    3. 检查安全启动状态
    ...
    ...    预期结果:
    ...    - 基于虚拟化的安全性已启用
    ...    - 内存完整性（HVCI）已启用
    ...    - 安全启动已启用并配置正确
    [Tags]    SEC-010    系统安全    中优先级    中
    ${result}=    基于虚拟化的安全性检测
    Log    ${result}
    ${details}=    获取测试结果详细信息    ${result}
    Log    ${details}
