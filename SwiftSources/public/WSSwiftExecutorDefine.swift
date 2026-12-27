//
//  WSSwiftExecutorDefinition.swift
//  WSExecutorCore
//
//  Created by SmithJackyson on 2026/11/22.
//

import WSExecutorCore

public typealias WSSwiftExecutorString = @convention(c) () -> WSExecutorString
public typealias WSSwiftExecutorOptionalString = @convention(c) () -> WSExecutorString?
public typealias WSSwiftExecutorList = @convention(c) () -> WSExecutorStringList
public typealias WSSwiftExecutorExperiment = @convention(c) () -> WSExecutorExperimentList

public struct WSSwiftExecutorOptions {
  public struct Experiment {
    public let key: String
    public let group: String
    
    public init(key: String, group: String) {
      self.key = key
      self.group = group
    }
  }
  
  public let period: WSExecutorPeriod
  public let priority: WSExecutorPriority
  public let group: String?
  public let targetClass: String?
  public let delayTime: WSExecutorTime
  public let timeout: WSExecutorTime
  public let flag: WSExecutorFlag
  public let condition: WSExecutorCondition
  public let featureKey: [String]?
  public let experiment: [WSSwiftExecutorOptions.Experiment]?
  public let retryCount: UInt8
  public let retryDelayTime: WSExecutorTime
  public let disable: Bool
  
  public init(
    period: WSExecutorPeriod,
    priority: WSExecutorPriority,
    group: String? = nil,
    targetClass: String? = nil,
    delayTime: WSExecutorTime = 0,
    timeout: WSExecutorTime = 0,
    flag: WSExecutorFlag = [],
    condition: WSExecutorCondition = [],
    featureKey: [String]? = nil,
    experiment: [WSSwiftExecutorOptions.Experiment]? = nil,
    retryCount: UInt8 = 0,
    retryDelayTime: WSExecutorTime = 0,
    disable: Bool = false,
  ) {
    self.period = period
    self.priority = priority
    self.group = group
    self.targetClass = targetClass
    self.delayTime = delayTime
    self.timeout = timeout
    self.flag = flag
    self.condition = condition
    self.featureKey = featureKey
    self.experiment = experiment
    self.retryCount = retryCount
    self.retryDelayTime = retryDelayTime
    self.disable = disable
  }
}

public typealias WSTupleExecutorOptions = (
  period: UInt8,
  priority: WSExecutorPriority,
  group: WSSwiftExecutorOptionalString,
  targetClass: WSSwiftExecutorOptionalString,
  delayTime: WSExecutorTime,
  timeout: WSExecutorTime,
  flag: UInt32,
  condition: UInt32,
  featureKey: WSSwiftExecutorList,
  experiment: WSSwiftExecutorExperiment,
  retryCount: UInt8,
  retryDelayTime: WSExecutorTime,
  disable: Bool,
)

public typealias WSSwiftExecutorDescriptor = (
  name: WSSwiftExecutorString,
  options: WSTupleExecutorOptions,
  dependencies: WSSwiftExecutorList,
  executor: WSExecutor
)
