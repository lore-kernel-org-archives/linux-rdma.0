Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796806384;
	b=KC9N9NfXN9KLzfn1W9pzGpOcFq9pGHgpL1iKYxq6Qw4zme+EQVx134jFzrvBIOtGfXih
	 AYKFdsurrrV48T9/hiIYwOtT1BA8rm1lWlRIXOjNMLncESYorI51gewMz3iV8JtyjC7KJ
	 q4Sm7KmHihO2R++1CBVIOfhJh6de/dJdbHMnfkxxn+Up2WX9pnmB1QofswZEG3ZwSQnab
	 DuCE9Kb9ZuSX5B5bKzRhP/FPIg1eZwgb+pfsy7KI0CEPQY1UrgQYqQD1dwSuATnOa5+6s
	 tOn/v48Ydxo33lXE7rkDdUKkQCBfMR+FkXU9IEPi1CzT1ef0fWl5V3OzblYkHgyzwrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796806384;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=FezF/I4McObxo+VYN+EppaXrMYTfkaefe3TraJhuPGE=;
	b=kDsS+ZKGLTcaXieSnDVKH3TAIFo3zmJcJIU1DZvp6ywQOM/N5rj9USCqxacaU7/yqtAx
	 7q8otGitRBnUviHR/qEj65BojJS0HvakvcziR0PKhkOseAdQDrkhFdLuQv7b8/AgfXkor
	 HUwdrTaxh+IsjlPymY+t2+dauyIVyDpyS/Z/qYzEthcfbJ8iynSlhn1by5WFBRhvcFVqK
	 xFsg8hcBL6KVw6eIftid3RuEl6QQZDnj24cCtS/L3ryTZZHS8SfHwJ1DFLW9AsPjLsjGa
	 jqLpK0NoKo0Nin7inUJdMHOoshFmlAq/XRvBBJAfTksDgXKoU6E5J+pdWenGKr4A7yQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=FOrloFd2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.124
Received: from outbound-ip191b.ess.barracuda.com (outbound-ip191b.ess.barracuda.com [209.222.82.124])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A603A606A31D;
	Wed,  9 Dec 2026 08:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A603A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=FOrloFd2
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11023079.outbound.protection.outlook.com [40.93.196.79]) by mx-outbound44-113.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Wed, 09 Dec 2026 08:52:36 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Oae0aaST7cmjV+8Ny2bVY/DAWYP/Y2fV8GTjElRdwRMCKmy5jaNDH816e2xVpSzPhwPG6IxMyopBeq6rsXElx/ogFRXx9zUoFabHI/Wv3sxSaHxuNMZ4eQSkBuMD6g+J5wt8qBh8wlu2+qcMXbSJ1lBlefHT335LNRRXsB/kQ7H+tbbq8Yb2niJHCwKYmiaB2L0TjPc35sm1mQzWLJOoJYNw1uVnZdX9sb9EHMY5/VnzDD8XtZXVKmjIUmPrOjx5UXtZZ4leiR6/XWgX+Z2KTReogHh/cYWWhl/reWlp3r/5bSVwOq4CHk03SVyIHsm+Ibk5gLt4aiXeBpzrEc0gGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FezF/I4McObxo+VYN+EppaXrMYTfkaefe3TraJhuPGE=;
 b=BJkVkh/2gBDYeD7q2hJQ8ifPKK7mmWx/h+8r9zjS+PD2PVu2fGlK1qJzGqyOeYSU0c9TBgkNRMoavPgO4+OtOFLzW8yPKjD8DARqSgF2LYnTjM0CDejZ2opr3irpcg/uMrARUi8X6pkt22INbrfj1y/SjuszkfWY/DxiHt85Hdh71mNy/bxYzQUpMgFsYVe5jsAw5Ba92w7dZ6oqVgOSsTFH2i3csdEDfhVynqGnLiPOD9dOm3WeydUQ/T2L90M3RxdGqnZ7PKbKnKzIl7/QSeS8fWQO96Qfrswe1Wtr1SeUqZgQ3Iq0vglelrkum5LqLsOQ4g1SfBrFC1Ntx0T6cQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FezF/I4McObxo+VYN+EppaXrMYTfkaefe3TraJhuPGE=;
 b=FOrloFd2KBjcIL1Q5MfetCzsak4GaJ8blSU5bybW6j/Dx6mnb7Fypg9JNoz4POu9/k3bOx0ORh9c+IKKd/oUn1J74CUbmf1vapJADT1NyGJFJAbAXQBGQ0pyk7LDjX+/wInk7TvLqFXBHu36/tXtsbpyxSXjL05jjg7vyXkuWyI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from PH0PR19MB5574.namprd19.prod.outlook.com (2603:10b6:510:141::6)
 by EA3PR19MB318836.namprd19.prod.outlook.com (2603:10b6:303:2ea::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 08:52:34 +0000
Received: from PH0PR19MB5574.namprd19.prod.outlook.com
 ([fe80::cd51:87f6:9667:b933]) by PH0PR19MB5574.namprd19.prod.outlook.com
 ([fe80::cd51:87f6:9667:b933%3]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 08:52:34 +0000
Date: Wed, 9 Dec 2026 09:52:10 +0100
From: Etienne AUJAMES <eaujames@ddn.com>
To: Dragos Tatulea <dtatulea@nvidia.com>
Cc: Tariq Toukan <tariqt@nvidia.com>, Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>, Mark Bloch <mbloch@nvidia.com>,
	netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
	Feng Liu <feliu@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	COURRIER Guillaume <guillaume.courrier@cea.fr>,
	Jean-Francois LASSIGNARDIE <jean-francois.lassignardie@bull.com>
Subject: Re: [PATCH] net/mlx5e: preallocate child PKEY channel_stats at init
Message-ID: <axkWutFqfYeAm224@eaujamesFR0130>
References: <axEqaGn--mwLclsc@eaujamesFR0130>
 <8a4034fb-64f1-4693-b73f-c3c0eb1331db@nvidia.com>
 <axbL_EEqmyLF4swO@eaujamesFR0130>
 <059dbdde-9e0a-438c-9953-369f7c7ca60e@nvidia.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <059dbdde-9e0a-438c-9953-369f7c7ca60e@nvidia.com>
X-ClientProxiedBy: PAZP264CA0139.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:1f8::22) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH0PR19MB5574:EE_|EA3PR19MB318836:EE_
X-MS-Office365-Filtering-Correlation-Id: 7cb63bd1-094e-4bad-1b38-08df55d1c3c8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|1800799024|376014|366016|19092799006|23010399003|7416014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	hPs9n+uqFltvAtPgRATQFivMa4z3psbFGIzc0xKp4nSGQ/DqYhVpEabrnYunHSzpZpjL97wtmLa4ZgX7487kdO+4vbt0oyRDo5JBuC5+GDbdZ+DJ3bGWQcaOdvZwGKhnfVJF4nC7xZb1fWPlByEd8xeslul16Cg1PEthEDDQvo/NWYgeNmNQds6k2ozEfe8k3vD7ILam/USNk2ODpcHrfokyIFn7RQr06BqajfDh2OrgzIrW/gZ2y7jfZBW0av5hA8hvwvo9lY/+o8P1LLpvjjgRGkKYtWHV+3NVsQCUBu6aBXZj11YMVeHi0SFKKLa1FzfzLhSeHAdFbUN2XfBR4oVYq5xv59ASF0Q9bJhem5be5yItMUM4b05j5znImtGUmGda8pHy5h1Zv+c49bjN67SOG2dzDRZgMN16wQfo7V5e1Kt8lN8YvByeuzxTnan2vxeYkKOq8VoXXzgAtNlGGr7CtgvJL+YA8oTDgyISV1Ft9vPfnHOnSCAza/7uSpZGp9ZHJvlF8eFWkxJKlQtNX2zCcoUWcABLEeWITYarOsCB+zfJCLI0Txlpls0NR2RG3bjzV22BLdWzhxEGar7rr0fhnEqeLH3ljunKc4QHwh03+FwJy35B6OXMbN6xWdrRY79+UG7xahjLhrkeUNtN5rNkaVUlWNXTAJb3EyAOk3c=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH0PR19MB5574.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(1800799024)(376014)(366016)(19092799006)(23010399003)(7416014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YkaTCqvGBTp83vqxMiJXWIAhDBggxpH7xsVV2TKtBPyDhT9V9oLElAUByeLk?=
 =?us-ascii?Q?p3efGTmgCUiTQpCvTiwCgOE76K7lkWF8nDGkzkKDk/Bz9uwZeh5nIX9H+fog?=
 =?us-ascii?Q?6etiPZrfB28OJJuFdIoV1M1mc+BQHsp1g251yUpNGcBCGiZjhNs0z3+UPazV?=
 =?us-ascii?Q?eE9unet/wv4xK+nK/HUKRB1xUwVTrM1OlJlpQ+6cbiW6dpNSsnEZ12pk06h8?=
 =?us-ascii?Q?EARX1pYYIJsMtEvkQeYpitI8RQN/LpF3diEgTDSHRSC0XKC4R23P9pJFjyOv?=
 =?us-ascii?Q?cYQXenn7V2n8o5GE9ljiTkIdhHBKrgwZv9F54MSFf2nWIPab9HRjV0p/hczi?=
 =?us-ascii?Q?jqg+agxZjp3v54sUoiJE3Hkc6GKzBwvzr3T8ytU/YOdR8EgbGgZe5tn552Dv?=
 =?us-ascii?Q?jGnZIqDSwowxiittF6SZHGjSIEMaJAsp6SyBqvub1nSe7KUU4EuNO6AUHr3A?=
 =?us-ascii?Q?hJbJqUvQdu4LpKh97RNuV+BFVz3Hh7hsSSVUw0JI6oXecKqSZ5HbJeigIlr9?=
 =?us-ascii?Q?XqAz0Ns2am+74e7lRHnJb0HnpGV3ehh3YsSmzbMa5GwfDNC0qa50WzFJr5de?=
 =?us-ascii?Q?jHJmsLl2XRPdHAwBSql3AfJ78HVNGdsEELo85CClvdieyIxUxo2b5LFnYL5g?=
 =?us-ascii?Q?mZek2Qrl1u+gEw33GgQRnou2NIl33pjlV+8LosFYKhUCyd0XG/lc9J6/Gf3h?=
 =?us-ascii?Q?9fOZL8Rkk5l0JqW0wmEDu9ybN4UwEewmGuXy1srQ+v+9mn8njEsvX0cTnlv8?=
 =?us-ascii?Q?IEInBYyFdvU5E/t3oz8iFFcHxXpsIUkJO4cumPoAgEjbNej7YYmwHzqyhsgi?=
 =?us-ascii?Q?LI/pqzAiWitUMT7mVvXAjQQHtADnU3nm9jQInFQhZISz5obkUsL4+Ksnz+hr?=
 =?us-ascii?Q?7EZJWu+1L1tNL5O1Rx6cBshKrU9Yu8SQJcGSPwdtQzTvQd4WDVmWNAGMp/FG?=
 =?us-ascii?Q?TylJTtCDjZmOIwnXvA1/+wup/4/+019IobSRU4Ae+xH79YxF/aKO24b3hT+o?=
 =?us-ascii?Q?xTnucBa8lCtbi+6NBydjMB12yunHsAyNWWguy92qNEo2qL//A4TQEh5FdzON?=
 =?us-ascii?Q?120a3Rnz5kGSw50DkzDLzbjcRMRNQ3RO6ACdwG7xp2jmIdToH05Whq0R52BJ?=
 =?us-ascii?Q?Exg5kIpx1d5KFd7R3+fnuiTgkdY2PQRLk8MrwaSjzcKWQUd/n2pZz2tjQvuS?=
 =?us-ascii?Q?e0LrC2RuLYYTvC9HaK7Rl9wR8ekA1ex+vW+NAWKouCozyQDId0vtpK7f1Nkx?=
 =?us-ascii?Q?h86Bw0vAsDuofnDzlaVyiJwweixaP9HYLtd7CuWYBgCYzk8N4NaCsJ6c4NgF?=
 =?us-ascii?Q?51IWiCu9w4t5nd5nekmDpBJzcE360lz1ZlcZTtH0okpuIb/leQFKGYcrgn32?=
 =?us-ascii?Q?teMwGutA7xdzPDRDgBvwj6/96mV2NXzbb8F329xF2iqOByKXr9914ZXxQKX7?=
 =?us-ascii?Q?mVsZt9SnXsp/Yod/6itXxAlH7lNcq0GkgXtfbqMblk3cezfSJsIsXD2HwE//?=
 =?us-ascii?Q?txinhI03KEhKpF5sHu6Wk3WvXz3tNtZ9/R1H1TvbGxw5DkZ+PtDsVtzlUUt3?=
 =?us-ascii?Q?T62VGbt9mJIQ7OjJ4HugPQDsDO2uvsym5jIDTqV9AOt4OILcyOZ2oCLMknMM?=
 =?us-ascii?Q?OKStDXL9vuoAuwxYS0UGrKA+tOWMJ8Ixc/YrM7vWoGUbaV4RZpLweiYjEQxc?=
 =?us-ascii?Q?TDL4evMBdKaCAN4Tpdv967unCe/1BZ8ea6rv7bGwvX5ZeLZSiwvZpawiSMe7?=
 =?us-ascii?Q?/5E0+B0OMXHt9vAJgdHrn3+smdV+HoKI6vPz4kOvyjyHHnVF8b5AEW1B5Nth?=
X-MS-Exchange-AntiSpam-MessageData-1: FOJs3TtVnP6Tkg==
X-Exchange-RoutingPolicyChecked:
	oGfiVVt9KbPQ8oRbwBVx4k7c+lM7qSbS99uvzO7h+asot48GytN6CF8AOvlo1LGsYdBYiN3z/rDoDdEXZ59kpdnbMthvTPwkjNB6O1LxrLjHBlF6cRR5w46lMxyfoS7TU878RTsl5Z6WFsaixu0rMWWamAwNwTMFMJ7wdgGrVWUReKCdJhYBWbeSbtE8T0w0xWtwSbQvAHcTr83Q1gTmSUn/OVLlig4zvwzp/ALYMNLmiKpZuEWaFiTV+zoXmvVmVK3ToeMUicvLjpficjc+iqJVewMXeVFCLcgG4ecs+TDMVtmtZlzXJFNkuGPIPg6nyGNgK3Md7NgtqvjJVUqGWw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	UEfbhUqB8BiaBa4I1z5mpfst9dP9oFQIb3qfZBDms4/UET61OBdxlwDCrOjabubfy93BIODJsqwNXyU0KQTUO8k24YwPi9CWhE0a8lwK1VZXhsbqzMxTI3Jhzms2isuIyQlZ6RSV18srO62sRx1QAm307wlrYYpux8+0jox+er7JnnP9GmVrp73XEYzIAwHCinbMg8NdJ2NOsyg8jagd0i9mZMwrmcBbFBpmI021msWGWWIVPfLrIiOsZlDsT5QY0xz3bo4Uz3WBrPtelxonv6FNEYXAHHm5xduOP6ZhVMu0NHRe5xQ4vQwjssoFvmS3HPFoVscQ93Yj9BqtcWERmCQAT+zTrWWvJ/k5/xMZVMB51xgUepCN/sReopQP9jcZPGuP0RMIyzXqA5doNSe7T6fkGoroEHk/u9r6XPlpkC1SNRE+rHNZYAMdpYky/u2xPv3NfpfhjonfnYobPQkYLGOnGdBNeRTFHEJJ6QIhBKSIE0iRZMSEI+Prrfc49TUs6HyPKTfDezKBLKM+kv4wNh0es2vl7+j7n20H794+C+1gRZCg3ovBhZBf01aYqH5SJHHV++9AgTq095ZqyG+xJoCFemdpjYiAS2C85KUMHFAMHk0JE1jBaqMusw/P21oLAYWBQVsPR0YO+CQtCXnfpA==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7cb63bd1-094e-4bad-1b38-08df55d1c3c8
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 08:52:33.9878
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: D07FU+MHyo4dKaLiQHoA9zWlqaOw8dZQG4joFB45vpobGAXX2qP8TPYYxV+u/CwDuQ6Ec8JV15TcDLoym7LG5w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR19MB318836
X-BESS-ID: 1796806356-111377-25221-9472-1
X-BESS-VER: 2019.1_20261207.1758
X-BESS-Apparent-Source-IP: 40.93.196.79
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVoaGFgZAVgZQ0MwoxTgxzTglMc
	Ui0dwgLTnNyAJIGFtYWpoZJpmYminVxgIAj0WSr0EAAAA=
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278166 [from 
	cloudscan20-227.us-east-2b.ess.aws.cudaops.com]
	Rule breakdown below
	 pts rule name              description
	---- ---------------------- --------------------------------
	0.00 BSF_BESS_OUTBOUND      META: BESS Outbound 
X-BESS-Outbound-Spam-Status: SCORE=0.00 using account:ESS124931 scores of KILL_LEVEL=7.0 tests=BSF_BESS_OUTBOUND
X-BESS-BRTS-Status:1

On 07/12/26, Dragos Tatulea wrote:
> So to recap, there are 3 separate fixes:
> 1) Move mlx5_fs_add_rx_underlay_qpn() after mlx5e_open_channels()
> 2) Init num_channels to priv->max_nch in mlx5i_pkey_init()
> 3) Do the (if->max_nch < ...) check

For 2, 3), I tried to inherit the num_channels from the parent in
mlx5i_pkey_dev_init(). This make sure the same number of channel are
allocated on the child and parent. This looks like this:

static int mlx5i_pkey_dev_init(struct net_device *dev)
[...]
+       parent_priv = mlx5i_epriv(parent_dev);
+       mutex_lock(&parent_priv->state_lock);
+
+       nch = parent_priv->channels.params.num_channels;
+       if (priv->max_nch < nch) {
[...]
+       /* Inherit from the parent num_channels */
+       new_params = priv->channels.params;
+       new_params.num_channels = nch;
+       err = mlx5e_safe_switch_params(priv, &new_params,
+                                      mlx5e_num_channels_changed_ctx, NULL,
+                                      false);
[...]

This is more complex. I'll try both versions today to observe the
behavior when the parent channel count has changed.
Let me know what you think.

Thanks,

Etienne
