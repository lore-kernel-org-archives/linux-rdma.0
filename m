Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797508307;
	b=jhXPxb4WDr8NpT7BGDTDUuhgRvC9VU+So371hKnhXtQ/09fwgKFkj8oeCEejAvpfsDqI
	 4oJLrahPKQoOaOQRNmVS06wjYAHjz/GGgMI+QOZZSc+poRJSYWK2igrbWL5fJDrxqSN30
	 zEG9rVbdfiOmBNJIL4s6BXsI20Nqh9nepAd4xh0ipyA4wgbDR2I2G7K3xDH1KkAbcppUx
	 B+YyFNfosjKZXrHPnr2pi39k23zgqcFciYFlyaciwjgK/8IWyX3Zq3RRA2V5SsD2IA1hA
	 Q92OEd3Mi15XBPQVySpJcvYYVCtGjW7kNFZRNf8VxW4KAHNlG1ESNH9qTHUWEE4KrtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508307;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=15cqmAhWEjgFIDGyz8IyAt4CWOHEiA7UTQNyZon149I=;
	b=zOoT2fVLPW2Ov3Z/LUoz0LoCPQeIqfMSRMEQdFyrJJ/JX4jdnyWFWOApjfWLqab5Gpnc
	 /eWsPNUHqducjrWM6ca1mccXyGapnbr49Z7Awvl7uDkN501YYKL14UBP55eKLsW02UP2x
	 R0Q6lpxCurOJeUh5b8ab/+6atDyiCjHrzdTg7CEK52ujQwrMM671Wt7bVh0ib7UuG83jv
	 VIqbjTSFAQrLjzZDwYHHPw8TBAPUi6s2Cylqg7+ObJcHFawL8mExlIdlZl+B4DKcvuDpn
	 Y5Q7HA0LfxR2qirVJLp+poFK1wkaDS90hfNSRDKZghFsghDvwlZGW6EpGu4p0zuoRRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UI8uvgit;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.11
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011011.outbound.protection.outlook.com [52.101.57.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98923606A31D;
	Thu, 17 Dec 2026 11:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98923606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UI8uvgit
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TKDkaVCEw8H8x52Gg0Ax/e+CaQ5Yrl/I6k/hhcE7fnEfrsv1FVHO/WzZwulPWag0QiAYEZDIzqf6y5mOywjnkwnovygFpoYBM76iCKts0SKjcNtTthmLOjnL2+KgFy+OscXOCjeLPzAV90YrHeqdX1j1mrAZrgijZbCk/Z62WklMd19WTLn4Yq8nJS8MaiufMogOjo09qulCpG51ZgOWvBoS/yvggXkfwG61BF0PP5sH9zjms3Oc3ZA6DtOtZ1g64zno2JQNvBn9y2o7bliVB3LdTMW1COBkIGHsFtmuVR8c7q98eB1eYrFYbyAD3FBiPz3DcJ4ca7FaRWd7+2Ue3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=15cqmAhWEjgFIDGyz8IyAt4CWOHEiA7UTQNyZon149I=;
 b=U/bldwg805aeaSoJR+qj2eLW9+61M+fT8CUSsucPu+/9hqtDofgHIRxYVJKdknoLkAOh4wZL2adddrmjo5qW7NSrCZt1CdTrvkBZV79p6ObN8hiMbPGNJwADCLn1AsNntSkfJIPRNP3Vdl8EZd+Z0fOLKAWHrBCra8jgk8/nhXQ22RE+uN3QCar46UFZ0TF3ZjuEIME+I/Xu1cjp+Ed0+Nl9f68goRf0XsHFIPiWWLVwQOjpf5And+LSEvZCFgS96a4GIcIBBjA0mu2rP0XXWRBFypdB+X/jCHER9UNAEjZkLG0KO43Ntp81AM/kRiqZ8XEDgwvG0Vsh85iilgOFXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=kernel.org smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=15cqmAhWEjgFIDGyz8IyAt4CWOHEiA7UTQNyZon149I=;
 b=UI8uvgitlqo9BO2+VgmcBd+HV/vOCvoq+ZWb4tMcbzq108HKxJhPvY5lQJ7vIO6DFAWlj+BKsc8SPutoJkheJqfZ5Jwzb05q465cpeSlcpYavYhZm+oryFFTLCjND7PCCzUvF6Ua/A9xZU+0d1hNyXmZGM5W/QyF9q0Wc8eFMr76QdNPlLY/5N4i0EaW2ILNqkDbJKi818M9CB5KlYm7gBV2f5akjqvX3bzR2SHdO+33UYkWdSH/AOQllhVwQqcsEW+QFNP+48K5utdHA+46gkMXFmqgpqwhj1HM07pTIBoYaQ6Qu80rZaVAg/YsJurDU2o6Zkn1rNePr9zEVOiObA==
Received: from DM6PR08CA0041.namprd08.prod.outlook.com (2603:10b6:5:1e0::15)
 by LV3PR12MB9215.namprd12.prod.outlook.com (2603:10b6:408:1a0::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:51:43 +0000
Received: from DS2PEPF00007108.namprd05.prod.outlook.com
 (2603:10b6:5:1e0:cafe::a) by DM6PR08CA0041.outlook.office365.com
 (2603:10b6:5:1e0::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 11:51:43 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 DS2PEPF00007108.mail.protection.outlook.com (10.167.23.71) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 11:51:42 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 03:51:28 -0800
Received: from yoav-mlt.nvidia.com (10.126.230.37) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 03:51:26 -0800
From: Yoav Cohen <yoav@nvidia.com>
To: Leon Romanovsky <leon@kernel.org>
CC: Jason Gunthorpe <jgg@ziepe.ca>, <linux-rdma@vger.kernel.org>,
	<jholzman@nvidia.com>, <omril@nvidia.com>, <ofer@nvidia.com>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH 1/1] RDMA/cma: Don't write the CMA header for AF_IB
Date: Thu, 17 Dec 2026 13:51:17 +0200
Message-ID: <20261217115117.30388-1-yoav@nvidia.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217103451.GQ32164@unreal>
References:
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: rnnvmail201.nvidia.com (10.129.68.8) To
 rnnvmail201.nvidia.com (10.129.68.8)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00007108:EE_|LV3PR12MB9215:EE_
X-MS-Office365-Filtering-Correlation-Id: bd3a8af2-3e15-4730-a6d1-08df5c341e75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|22082099003|18002099003|261102123227099003|10067099003|261026121527099003|261021121427099003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	0HB6kbPQrcTDQfoqHNKKqiS4UXfY22LaaWUjPfXb6jps7YemwujKfXEUB9h2eZDodp7IlLO/IicozW/Vq5fRjA7HA3jwxzscmE3ycuhk+EGH/GoP3hAq1FlYaoPlZ9Je7f4SDFRB+SmBRNt35sVs1VDrnFQR0MSdn4lBQb1wiK5b/iq143BjHvg8BQIMXc6idMuCjzxYhhFA5SyjDia39t+QA9cSVTBGHqycqY0sYEd279/rPC9PaqtW1mOgKhwG00I4CteotLcstORB9nyvJjvcaydkupqGCBGbVO11B0No8fHmRUVa4m/OJr/Zr3+AapkWg141+LXMrp6o5hBifHS105iEwCvnVRA69GnNq6azog/JjfNBge1Z/+FoUsJl7fN/jy07JVzhFbGhPkjFg2yfLdyJOwiAqh4OIITWvJZXahfl9pxdYpbdy8O8a3jIKhnEanCf5T1lmM3Re2ssKTEAc+MGF8/rCzBAkhRdhbIJYepxYII5rvTGHcYUlEjwrPVovf5rYcKMJ86B8zelZqK+2qlEe4ijahZHyLqNzls7uZtYBS2Po2kF5Lzzf4qYycYO11P0UsyxvN/Pvqmt/MoRSNrBBmHcpex8LWVVy0WClZFFlWVNIYUxBrxcO7HgCVRvSKSmhNC+1bdH9nm4ZSLqzAs9aqpM3bqgWlJL9+Ni2p64oSQeNUYvw3jeuB2X6+sN7NeTfZCoeIkRdddcow==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(22082099003)(18002099003)(261102123227099003)(10067099003)(261026121527099003)(261021121427099003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LuQDo8i6V5tRJ3Fb+gi69G6dr0IrYTXLds9iqx0HW++rjUM4aWjyrfcRf0Bzh0EMqFtiAj4Kp8WQsPZ4FPmX5tOdcFwwrlzy92QXoZRujf2icpkScJI/hH/TbzeITHw8j2OqcJMXae2y/aPbfbsc/0jdb1fP97t+9U/sNDMGJT1cu1GwGYahI7BRHHfMR8cJPt4tEH14lurvg0A5m8PjZJuZZp6kuDXncMVG2wuoURvn0Xooh5otB6Q9D8m9GCrOJ08ogHVnGgxUzzuG99BY+ONNImJdgJOxjD5FLG5LwM2c2NKzjXMQOBkQV1gLD+QFLUzt/f9pTP66otmKkDJi3uAiQWLwyaU4C7+Rvr9zOFyUCo/a0Bj8FnxMbOG4CmxWPhDi60MMWv4LlYydzbnPeeHMSGCPnxb+tCiVWsA2kBl/a0rFTar1/VmA6Ma1jFMr
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:51:42.7543
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bd3a8af2-3e15-4730-a6d1-08df5c341e75
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00007108.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR12MB9215

On Thu, Dec 17, 2026 at 12:34:51PM +0200, Leon Romanovsky wrote:
> Based on my understanding of the IBTA specification, the current code behaves
> exactly as specified.

CA11-7 covers the RDMA IP CM service IDs. AF_IB uses application-chosen
service IDs, and cma_user_data_offset() already returns 0 for it, so the
caller's data starts at byte 0. cma_format_hdr() then overwrites that byte.

v2 (<20261213181107.37439-2-yoav@nvidia.com>) adds an AF_IB listener
fallback on the passive side, but an unpatched receiver still rejects a
patched sender whenever the first byte is non-zero. If you'd rather not
touch the receive side, would you take a doc note that AF_IB private data
must start with two zero bytes?

Thanks,
Yoav
