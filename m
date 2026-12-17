Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797525036;
	b=FP/G1DlZKfT+/lhtiEXX8B6XCOgsX3Jiwri7peCf2I73Xow0DVlblburU+eiUdoccRad
	 mASa3CGcfAdiwtYd64ng4jv7SP3gdTC4r7IfcqwrFWyuQpTkYg0W/w+zlsjkEVsalQcQE
	 sr41s9+BeZCdqEjRAQBaywswqWMhUEVnYiSM9sIBuKv9ObGOEKH46hPi2X1CN1MzZWCp2
	 5irQxozmHUeUHzoIhSENBQ3dS8fppvxaqaVYe7x0eiL3VyvHbBb2/L2l2GKHiFyl1LXs4
	 0zpR03lAv2kpQzuGeLzDxMDlERLW8F585qh7fy6ZMsTD4MmIO+7Cuayf0akh1DTFLIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-BESS-ID:
	 X-BESS-VER:X-BESS-Apparent-Source-IP:X-BESS-Parts:
	 X-BESS-Outbound-Spam-Score:X-BESS-Outbound-Spam-Report:
	 X-BESS-Outbound-Spam-Status:X-BESS-BRTS-Status;
	bh=oTDg4DpOyKZJReO5pnNRCzg0lbGKtsd4lskLaQ+gRAo=;
	b=P4R3FY5BDIuEoEPx/s4rkNVgBDz9MKNhTuE/VejNFeL9vfs3jciy2SDPWv9wHMNeX3uy
	 bZyLcmHX4lgq+PAsS1UlByc2iJ4RCKuL9HYRd4MMTkcy35HeEOwMfXa5ZqEW0CVdK5Nx/
	 Ew968Wy6CTmwoItSZTI4YQlM43lnc1ftMBCzmejsBM/dsDO9RNeP0Cq26Kb6oMR6EkKLf
	 zp772xKSDDU3jm3CGtDACoticOeyaWDbLPrIHWfCbboxVvLuWHHCSJI+tSqm8BfxHzr+H
	 w1BUo8Tg9cJVpvgNdesQOzq9/DBWVoe1Gqmjz9r/rFk6hZVvnUbmT6/+a4S46hCgspw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b="luEy2tl/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.58
Received: from outbound-ip191a.ess.barracuda.com (outbound-ip191a.ess.barracuda.com [209.222.82.58])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8A2606A323;
	Thu, 17 Dec 2026 16:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A8A2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=luEy2tl/
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11022106.outbound.protection.outlook.com [52.101.48.106]) by mx-outbound43-204.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Thu, 17 Dec 2026 16:30:06 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kZBEMGhkb21h+86NLTYFHcqnGWKsDy7ghKY9RS3EV8j8hiOifJyLdKccaNlsiCoZqD+la5rh5XN5QqmFCIxTbiinrRDuF1sl2ZyJaNpIhkgksiI9hc2oUMA0CXvFOPVyNi49u5smGCoEQbwuUJkt13Id5Ojd181ZXjqFTCCPLZrQ+/i6SK8gcPWf2QprpGwthsaO4UkmDAUQy5o3zhfsibj+80DZTL9VB3lYeCl9tVmiwPjOwDDiPjMzQ3DrnQy9DR/kLkkIf7bhp4HsYojCdCSLS1/1ZKsISHGDZshOdUYuunCpEfG1Ijilb7c9YocMsrlrSDPe0Gwwg53gYxe7hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oTDg4DpOyKZJReO5pnNRCzg0lbGKtsd4lskLaQ+gRAo=;
 b=LUSbUUmnlH2YGFbsl0mViBG/7+QpO//FRgm2yOBDCx/ERy/I/tg4JvGLrwvTs6u9wJUgJKyqt8LM25jZ0XyfNwIkLpYEUvjvRsAMykKPig9lhsiyp4DyM4lr3qUSkrIyGzaqgam+8b/MzG74t7Of5PjtdXNknHxhM+Oa5OyHkjtHS9Dxg7ZtKln/CZjsQAoLxHASrDrciMLzwP6bZipVlu9XoeJh9A3l56/7z110AKWaJ892OgTF3gPr7sXlXZXBTS2fyVJfpfsqJHkW1HXhwPFW8Cf6d3qu6Q5FSQrECh0J7GnxJGpjyYMG0mENrBr3XKQe1ieMfbOkcCwEgPIbcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oTDg4DpOyKZJReO5pnNRCzg0lbGKtsd4lskLaQ+gRAo=;
 b=luEy2tl/fWezxlVke3jA/e2fOKmbVOQhO+upTg5Yhz3/q2eCjADa1H8GTl8ZA60n3gQlJEO7BZk7NTWG5fJWNR//9/erCo5xGW0RVvvXAVPjz5l8L8+B837xKI97FWGknD3XsLNRIfH1Gq8PAbr3ZwRT6l0422c06CmlyOKooBw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by BY3PR19MB5187.namprd19.prod.outlook.com (2603:10b6:a03:355::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 16:30:03 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Thu, 17 Dec 2026
 16:30:03 +0000
Date: Thu, 17 Dec 2026 17:29:44 +0100
From: Etienne AUJAMES <eaujames@ddn.com>
To: netdev-bot+sashiko@kernel.org
Cc: tariqt@nvidia.com, saeedm@nvidia.com, leon@kernel.org,
	dtatulea@nvidia.com, mbloch@nvidia.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org, feliu@nvidia.com, davem@davemloft.net,
	guillaume.courrier@cea.fr, jean-francois.lassignardie@bull.com,
	kuba@kernel.org
Subject: Re: [PATCH net RESEND 3/3] net/mlx5e: IPoIB, open PKEY child with
 max_nch channels
Message-ID: <ayQN-K_OxuECN1xA@eaujamesFR0130>
References: <45d661ce65c1e303b805668fbf2afe55a4b867c9.1797345886.git.eaujames@ddn.com>
 <179743595810.3136.18285546802852797938@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179743595810.3136.18285546802852797938@kernel.org>
X-ClientProxiedBy: PA7P264CA0209.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:36d::8) To SA1PR19MB5570.namprd19.prod.outlook.com
 (2603:10b6:806:236::11)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR19MB5570:EE_|BY3PR19MB5187:EE_
X-MS-Office365-Filtering-Correlation-Id: aae5f4b0-aa84-4bb5-222e-08df5c5b0099
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|10070799003|1800799024|376014|7416014|366016|23010399003|11063799006|4143699003|56012099006|261009223027099003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261022105027099003|261026140227099003|261102123227099003|261021135927099003|261022075727099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	W58jJqrxvISnx/x0CJLppFWrH1oBPstPRB0rEYDpGxtTEm4MqCRd6WlQGqSuNH5b8dnErW9Khbsg+cQniYXdEEMnMEe1lm6tJD2fAmTEdmgGE76SwuSogcppoXp0OgdNuXhjS89Sqx85W0d9aYQQNNB5NAJ36mkAbC5225DHFbnG3d6YTtIJskvJzQyG6kCl7FS2zntKhPQh9ikF/4kvnKudZaLaTNk5S7Ap12qcznlI/GGrkFNUpVQqAs08eaTPTTKCSxA79q2wYoAAOt0Gt4kTGWDDE70Ho0C5FPljQWUko66tiIKD747o7gcztU3N/LqVHVK9JSflhyQB/Bfx+7mielSyjiIdgml5TFGnsvYHBpaXAPtonkEl+m083+qkNO+H/PCh8U1jHtRowvdMGKVeC6pho7DNe7kSJegs20yuFvgmB41nomDEe6EFBKgFHDvO5dKpJBhDSp7YzxLw9MONF8yQWh5K6TSp9h9JTzlIJe78juv57OBm6pHYHaHFM+xRAqTALrlFH72lQNSAMqZHA7/sG7B+3NbFY2BTJf/Rh74uM99m0fWLQ+2v3psi6BkbVX2EJFnzp0sj9z7Ljd03mOyxNDbUlLR4TsPhZ4T4oV9g2JCyigQK97SiEMIc
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(10070799003)(1800799024)(376014)(7416014)(366016)(23010399003)(11063799006)(4143699003)(56012099006)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261022105027099003)(261026140227099003)(261102123227099003)(261021135927099003)(261022075727099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?OVFHMUdtWWFDdWhGSEJ1bU9sSzFNOTQrd1lCelpNLzJJVnQxdGIydmRJcEdu?=
 =?utf-8?B?TnJqSGd0eVFVdWRlaFE2SjNxMVZIaVBnMU9RUGJIUTZXaVBXRU1PTmxOc2E2?=
 =?utf-8?B?ZVNEd25BV3h3OGZyZjlxTVphc3hwYVhtWWFhK0pSbWxyU2N3d3ErZjJrYm1j?=
 =?utf-8?B?cWR4Z29aVkdXRFZ6VTZ3TEl4ZnlnK0NtR29WTWkrMlI3MFVzb0NnNlN6WnIv?=
 =?utf-8?B?dEVoTkc0czF6NC93TkVUMG82Z2k0eXVwWFF5ZXNURlhTcnhPNkRoaGVQd3Q2?=
 =?utf-8?B?QVNRNjlWUHBmMHlabjZGN1pkRFFZL1hkWGduMjRFdmxjbG55cEkyajkrWGY0?=
 =?utf-8?B?ZWxtZVJKTzN2dEF0aXhwQnVHaklmWHRlU1cvNmFBSmpsb3ZoSVNuR2VCVTAy?=
 =?utf-8?B?M0k3YzFmYmliTWpkMUdiYmtVMER3b0tWems0SnFEdUNaREVxOUFsRmxDaDFY?=
 =?utf-8?B?M1B3UTJ3YkpGdldTYldGRWN5TDZVcFBwNXNoMHZPMklKVU9aSHF1dFlrWmhF?=
 =?utf-8?B?MXRPYzBZZDB6ZVB3QUN4UEhkTVRsWWY3bUdjcEFaMGM5TlNCTllTZXpJaUo4?=
 =?utf-8?B?KzF4OU9SNEVGVlBrbDRwVzVGK01xWTFOeUF4S2hHaWQ5U2dOU0J2ZnBqVCtF?=
 =?utf-8?B?ekdRM3RqQm4zMWhVa1BUSkNLNGFtTFI1VkxBOHMzZ1E5QUV5R1V1bzdoYjFF?=
 =?utf-8?B?LzF1Z0p3bGN2ZmVzaHg2RkEzM2xJOXVtcStubXhSdWo3cW5lSTBGNUxkMDBj?=
 =?utf-8?B?eEE3S1dxTXJoM3Q4TkZ5WGM4TFRoN1YrejVuazdpK1RDRC9UcWdmQlVycXRr?=
 =?utf-8?B?aS9YemdhQWVlMyswWkNTVllwQVNvRTRCMFQ3NXREMmlYV0QzREMyaEs0ZzJ1?=
 =?utf-8?B?ZCtqYkhvSEdFYlN5NHh5VjRiTEJMcUZ1aFp2dDMvaTNkV2ExaTR1OGFhZUcv?=
 =?utf-8?B?emFtTDNKYXY4UllNWlNFMGRlTU8walNOY1dPdHFFbGdoMjU2aXpSdGFuOFNw?=
 =?utf-8?B?N01jNVdGcGtNZjZYQVJVRTUxaDBVLzNQUk9pOUlnNVMrUHVSYit0V3BqaEl6?=
 =?utf-8?B?bTRIY1FyWmxBMUxVN1QzTGxSUE50djhsZG85Szh0ekpRYVB0M1o4aGV0c2th?=
 =?utf-8?B?VFZZTEUvalBTZElFb3ZiOEdZYjk2eDNXdW85Nko4S2g3ZWpKZytDYTdIcTd5?=
 =?utf-8?B?VEl2VThKbG12dFBOazUvMlI3ME96VFRTeU9zOU4rWDh0d3FxTFp3NVQ0cjlQ?=
 =?utf-8?B?TUlwdThTRnQxbk1HYkZkQ0NaczNEcnB4ZHdObW1KQ1hTcU5kRXVZNVB4b1ZQ?=
 =?utf-8?B?Zmwwdk1CMHVzWGs5V2c1K1B2eU1ETFFScit1Wi9OOXFjZUxWWEtuZTR5NXNj?=
 =?utf-8?B?QVF2NFVrdlpqelk0eDJkQkx2eGg1R1MyOEJLRXh1aHBaaDRycHNLREt6cyt4?=
 =?utf-8?B?RytMLzMyQTZvWVdVQVhjdXdPd1VteG9ZK3UyWFVWLzlZeUFRdGRydXFKcUVr?=
 =?utf-8?B?OXQ3OW45ZXpVZ1VhWVZpZHdpREMwdk5zTXQ0dkN2cjlIN1hLRTFONFBoZy80?=
 =?utf-8?B?eDl4eTV0SzYzRnRmUG5lN2MyUklhWlJlQmcrSlE0NUFGb1IydUE2ZjZTNFJT?=
 =?utf-8?B?djcyckZTRW05UVd1Z1dDWmtGK09CZUFBUFdGaHRhZXBGRXhMOFA0VXk5bW9k?=
 =?utf-8?B?ekI4aWY0Ti9EV3dXbEROSjRrUGo4eFdwUEYySHdRYnFvRVNzRFhGTFlDdUtN?=
 =?utf-8?B?N3JycUpWcm1JeVUwOVRlRHVtQnhXdmJISklOK2JaYVM0Nzg0RFRRRmo3Lzha?=
 =?utf-8?B?OG0xdnpHY1Rwd0xnUTNoUk4ralA0bVNCQ1E2ZmNZdFYwd0kxT2g2Z2FDajV5?=
 =?utf-8?B?VCtWK0hNYXlKdTNZRWNadndOZFMxeHFyZmxZazJoTXRUTmxqY1VmNGFyNHlN?=
 =?utf-8?B?bkcwV2dBMzR4dmNFaDQxdHB0VEdVM0YxcDFmWHhCRC9oNmRLbVlkVmVYb3A0?=
 =?utf-8?B?OXArdGhIK2JYOUZPWFdTaGc3dVpyWXZ3L01BSG1vVjJlRm5MektjeWFPS3pq?=
 =?utf-8?B?V3BUNFRVWm5rZU4rTUJvNFJQZU4zdjZha2krbXY1ekR3S2hOazRmZ0tHTXdu?=
 =?utf-8?B?RmhoQXorNkE2NXFrRUw3dUZZd1BaZ0t2Nkg2YWRhaHFKSjRlWTRISmlyWU80?=
 =?utf-8?B?QXFMOGxWbUlWTDRzb2llc3MzUDNsc0RTWU1mV2RGSFVRWGNrb2E3bTJTQ0dm?=
 =?utf-8?B?azR2U0FwS2VuWUk3aXVvRk4vNisxN1hoYUhjSmx5SHVJNk9WQ3ArKzJEYjBR?=
 =?utf-8?B?eEZaSkkrcFFwTDRjSjZQaFU0WTY0KzR6a0VTcXd6UUNGUVY3RGlHTGE1WmJP?=
 =?utf-8?Q?jRDi9fWKVjgyMLbccNLaYqh0db/Iy8c2N69hugoEFZjp8?=
X-MS-Exchange-AntiSpam-MessageData-1: PwY0lD8HskMwrg==
X-Exchange-RoutingPolicyChecked:
	cC/3cx/UDX07fX6/doTHT0J+dGE32d/k/DmRSo0SjvDkA7MIsEiN2Xh8bR6lLegXQS/yoyTBwvUIffAw1XeGj1y+jOR42CSgVYiGHdkDzWqMn9ygrtvRbTbvhOztHklxpJo+/JggYlbzrUpSbtfEXAloEfovOaItRIUEM1+lPEEi0h7Ocuo/xdd7z97ebsxR7IyPupO1RUbE1++h8KQrc5O6v9qvrLObuuC0YTYsMHs4lXBF66VjjVgby+ItY12CP/o3khZN/lHsIojVmt5wbf5r5jlae30qE5duJs2kUHKRFs1vHJdyTZqlLm2ZKicUbD0u3+xUmgmdVDf2i1PtEQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	mnk9YCzcyCSgGM42ks3LEtUu6vmD+BJxfkF81VeS17+eB91q/o9oZLM1j22lL4Em/mOl1s1LNJONs8g5GdwSq116I9+ylYMHBRtkagtxoWeEE4IJMTbYTgoO0tBwWm8pZnMzY2ngS8yyW3ynD7l9jef6pimT6mEqUENCbO12thBTLVuqwlbmy6WjfrDKE2eipbF0NfIIOlh3wvBLDwHC/Lqj15kbaSwIcd5Z0IwaI5tRBaMpyTKg/5OLGUuCdKzVF0qTVCItCQEoef0TNM95eohIF5pcP2rnBYq/sWfTCV3KrxLxPC1rLWO/5AU+Szu4AVGl0rWWIMX8UFGKVB3ajTrqZ9khE6GYAfvCcYc2BWVM/S+P1be3ejUCD2SnW29AgNmdJETSP4gks0rGBOpbiraOFvO/nJyJgWVCinMOXLaHgTikahjVdMkRCcMSTTQANKgcORQJkM2+fX8obWTigwWZvSsfYyxOsJO46f+53ZmQrvt6xl6gzIE6ViRj/3+8hOnQmpiWvFSRGoHCE+BDDnm8GVpeER435Dpw6jMXL1/nE530m1iOjwXmuIMu6Pqsx5Pf0p+JHdfPm7hIimLay4WgaC9jt88nFLs9yZdeLriwP4sRQySkRnoMOirM1HAPS5QvHuOPIoESTOxxCmrl2Q==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aae5f4b0-aa84-4bb5-222e-08df5c5b0099
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:30:03.4405
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u2ncYX+sOPgwHR6Is34S19vpScxrV/lsfni9nj4NFYOx4I8Ttle+rENuN6H9Wi8Wh4hqgMoX359ZaVcXWf1JaA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY3PR19MB5187
X-BESS-ID: 1797525006-111212-10674-3493-1
X-BESS-VER: 2019.1_20261215.1938
X-BESS-Apparent-Source-IP: 52.101.48.106
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVqbmFhZAVgZQ0MQ8xcQ81cTUxC
	zZNC3V1CTR0szSwtzSPCk5xSIxLdVYqTYWAF5RujNBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278365 [from 
	cloudscan11-60.us-east-2a.ess.aws.cudaops.com]
	Rule breakdown below
	 pts rule name              description
	---- ---------------------- --------------------------------
	0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS124931 scores of KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status:1

On 16/12/26, netdev-bot+sashiko@kernel.org wrote:
> [You don't often get email from netdev-bot+sashiko@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] net/mlx5e: RTNL PKEY child creation still fails above 128
>   parent channels
> - [Medium] net/mlx5e: unconditional max_nch channels per PKEY child in
>   mlx5i_pkey_init()
> 
> --
> 
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> > @@ -307,6 +307,9 @@ static int mlx5i_pkey_init(struct mlx5_core_dev *mdev,
> >       /* Use dummy rqs */
> >       priv->channels.params.log_rq_mtu_frames = MLX5E_PARAMS_MINIMUM_LOG_RQ_SIZE;
> >
> > +     /* make sure: child num_channels >= parent num_channels */
> > +     priv->channels.params.num_channels = priv->max_nch;
> > +
> >       return 0;
> >  }
> >
> 
> [Severity: Medium]
> This makes every PKEY child open priv->max_nch channels, whatever the
> parent actually uses. mlx5e_build_nic_params() deliberately caps the
> default at MLX5E_MAX_NUM_CHANNELS / 2, and the parent normally stays
> there. So on the large hosts this patch targets, each child now opens
> up to twice as many channels as before. Yet only the parent's rq->ix
> range is ever used to index the child's channel_stats[].
> 
> Those extra channels have real costs:
> 
> - mlx5e_open_queues() creates the ICOSQ, TX SQ and RQ with their CQs.
>   The RQ is a dummy, but it still gets a page_pool and posted buffers.
> - mlx5e_open_channel() calls mlx5_comp_irqn_get(), which lazily
>   creates completion EQs for vectors that would otherwise stay unused.
> - Activating and deactivating the channels calls synchronize_net()
>   per channel, and several times per channel on close, all under
>   rtnl_lock. With RTNL held, each call is an expedited RCU grace
>   period.
> - IPOIB_FLUSH_HEAVY events repeat this stop and open for every child
>   interface.
> 
> Multiplied by the number of PKEY children, this adds up.
> 
> mlx5i_set_channels() already refuses to change the parent's channel
> count while ipriv->num_sub_interfaces > 0. Would it be enough to size
> the child from the parent's current real_num_rx_queues where the
> parent is known, instead of always using max_nch? Another option is
> to decouple the channel_stats[] sizing from the number of channels
> actually opened. Which approach do you prefer?

Before this patch, mlx5e_build_nic_params() sets the child num_channels
to min(128, max_nch), which is already max_nch in most cases:
- For a sysfs child, rxqs/txqs come from mlx5_rdma_rn_get_params(), as
  for the parent. The child max_nch is the parent's max_nch, which only
  exceeds 128 with more than 128 CPUs and PF_NUM_PF_MSIX > 128.
- For a netlink child, rxqs/txqs = min(num_possible_cpus(), 128) by
  default, so the child max_nch is <= 128.

So this patch only changes the child num_channels when max_nch > 128.
In that case, with a parent raised above 128 channels:
- a sysfs child opens max_nch channels, at least as many as the parent,
  instead of being rejected;
- a netlink child is still rejected by default; the admin has to pass
  large enough numrxqueues/numtxqueues to "ip link add".

Sizing the child from the parent's real_num_rx_queues would have to be
done in mlx5i_pkey_dev_init(), since the parent is not known yet in
mlx5i_pkey_init(). I would rather keep this fix minimal for net.

NB: PF_NUM_PF_MSIX defaults to 63 on ConnectX-6/ConnectX-7, so max_nch
is 63 with the firmware default.

> 
> [Severity: Medium]
> This only helps children whose netdev was allocated with more than
> 128 rx queues. priv->max_nch is computed by mlx5e_calc_max_nch(),
> which clamps it to netdev->num_rx_queues.
> 
> That works for the legacy sysfs path, where the queue counts come from
> mlx5_rdma_rn_get_params() and can reach MLX5E_MAX_NUM_CHANNELS. It
> does not work for a child created with ip link add ... type ipoib
> pkey .... There, rtnl_create_link() allocates the netdev through
> ipoib_link_ops. Its get_num_rx_queues and get_num_tx_queues callbacks
> both use ipoib_get_max_num_queues(), which returns
> min(num_possible_cpus(), 128).
> 
> Take the >128 channel setup described in the commit message. An
> rtnetlink-created child still ends up with max_nch, and therefore
> real_num_rx_queues, of at most 128. mlx5i_pkey_dev_init() then still
> rejects it with -EINVAL because that is below the parent's
> real_num_rx_queues. Unless userspace explicitly passes
> IFLA_NUM_RX_QUEUES and IFLA_NUM_TX_QUEUES, the problem this patch
> fixes is still there on the netlink path.
> 
> Should the netlink path be raised as well, either in
> ipoib_get_max_num_queues() or via the rdma netdev params? Or is it
> intentionally out of scope? If it is, please say so in the commit
> message, so nobody assumes the >128 case is fully covered.

This is intentionally out of scope: ipoib_get_max_num_queues() is
generic IPoIB code shared by all HCAs, and this series only modifies
the mlx5 driver.

> --
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1797345886.git.eaujames%40ddn.com
