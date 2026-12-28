Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798489959;
	b=t/rXJoYobObLFFlk7wz5mMmquuCPBAWCnh4FG2/mRR/TFkPkDVmM+W95U6znMHpUBD3D
	 xxgIvQHCO7b+Cgplbb9CCY5T21EfWYz7Ro2RJaOzd6PCp3QOclVCFWP1rdWyUljdHL+cl
	 1/u+hUuOaEZ7B8LMTfZp8YyGsv2Z9eB/h6bDDylse9nt/1hugYuHjHSsYyZWCSLMFEOPH
	 m9cOMm0QYzs/8luoJOnSJzYQS03s1Znmzc9sR3a9LDBSGgqMccXC5SfDAVoWnkZdcLdaL
	 ZgCaImnaVVmppYbFmGvUHI6YPl5UauRzF095KOYpHmDwlJgGIxJRG3wS+Je5PywEELg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489959;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Z7GSIYnQs8VxxcY8/cQ79N76ejt24A/OaTyE+hbzMO8=;
	b=jzEoqLADRcx9XA0cRRKvyo6EJpwVUEYIHa4GHUl250IIG96THJMPN5XXqNf/UbfLQiCB
	 Lqdkgo77nDBDbifWIA8iFNAQZdn6HFm5+BxYNg7Cml2f3vAi7vfy/ffQxlBkFMKF6xxYy
	 mt732nbaznnq+ZMT/FlnyOu39aJ8pm0wihR74LzGEKCdxpTXXZH5pnpBwasoSpv8Te5k1
	 VbZrdLofkvP/tX88fPnRdGtNeYQspCZyIMJhurnYWNmFjDRlBfj76pBvBXfnh2no3MlNe
	 VKZqF+mzRgW3oZFvyBhUsYFFxS6R/0x6S7PtjxaIJKVP8oqzvdWERrQxAu+HqOnn4Cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JtEuFcDs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.34
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010034.outbound.protection.outlook.com [52.101.85.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C52606A31F;
	Mon, 28 Dec 2026 20:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JtEuFcDs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V/7vRBt/2orvER9o8nwD9ki/vNErQvkA6EDa6GV1yIFNbeKx2X2HmfaKzUMapnrvoYNfgIVdS0RoLYMDV1gv+5uCU9L19mK8koAkCK6mlBD0BfvuoCK4C0gZZVZyaRGU+GQOO/rCDmZTPbLeJt4Sdd/Rgr/zrpPeL83EeNhxperIbaQApptesFdieAGVYvwIdWFsF7+RVz4mXRmmHCrgRViJ5GXV1aSViGhLUIPwyCJZ4ASbbE0X/6TduQaCwPO0K/jWAq5eg2Xp7IA5bBH+JxuVQyy0RxMt9xSIFhYdUmFKXiq9V8cHMz409VUlG7b+l7PQv9qpRMF2n2sg0M82lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z7GSIYnQs8VxxcY8/cQ79N76ejt24A/OaTyE+hbzMO8=;
 b=UlvJj8ASxiUlGNOgvtXpcyvzbEsivfzjZDd3rfmrZkVFLERvAL3XCd7XMhzzdCrmykch1SgprJIf4Kq/zT7D2pOH0yBwdDz2nRmFc15w/B6JJ7TCbfRnZWuQAp07tOKOJzi17I7dHmplTsDB5yGShsY0HMBAdLR2K4G6q+qZOYwfXGADwI4CA9jjodPUzTa46FokdVEmTsDIeCNE2WJ3tU7NJ6xo4TzfZOxgf4Pax30J/VRyJTlQqigD4jWhPEzhoidO08XUqpoebHsIZm/1m5+kvmBHEk5jn1XKln9TaQObTh4jSMHolaS/AgkWPyt/dpX7W5DTTvj1wL/fdJnmoA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Z7GSIYnQs8VxxcY8/cQ79N76ejt24A/OaTyE+hbzMO8=;
 b=JtEuFcDsT0A1ysbp+/5rHVMJS9txFKjgpdLD9sP1hUFMAxh5Xfl5b8aPM6XBcfj4Ro9H5EoYODeZpwXG2mllv0ndyUT/1mAu7kOyOImfbgmuPtdbCEAscxOjFQkMEf2tOkxf7bw2kqj3CjC1Auu8msZt7wOp3VqzSDS3RLJLP88PS+NxM3BBefCXcsoh3bVTdlT16NUKGIWQzevJr7Jehg2HKa+TTyJ9pSrkNn/r8PX6eYMdPeS0x7gnWyLUCuLCy1cJm0xyitbg2irEzqc5zd5Mzfg8wxA9lQCS1HDVH/5LZRLDb3Hifkzmxk+v/rEJFYc9xgYP0/sYKalHFVP32w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV8PR12MB9715.namprd12.prod.outlook.com
 (2603:10b6:408:2a0::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 20:32:36 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 20:32:36 +0000
Date: Mon, 28 Dec 2026 16:32:35 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Lee Jones <lee@kernel.org>
Cc: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Devesh Sharma <devesh.sharma@broadcom.com>,
	Doug Ledford <dledford@redhat.com>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/10] RDMA/bnxt_re: Validate SGE count in
 bnxt_re_post_srq_recv()
Message-ID: <20261228203235.GD407842@nvidia.com>
References: <20261207115153.2995616-1-lee@kernel.org>
 <20261207115153.2995616-2-lee@kernel.org>
 <20261209174418.GA1817689@nvidia.com>
 <1796910395.1.rdma-draft-01@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1796910395.1.rdma-draft-01@kernel.org>
X-ClientProxiedBy: YT4PR01CA0464.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d6::21) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV8PR12MB9715:EE_
X-MS-Office365-Filtering-Correlation-Id: d4405fb1-02c4-46d7-4e0e-08df6521b554
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|6133799003|22082099003|18002099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2gSoZWRiIqWWFv6deGlcw2bQIPlZFdlSt8epSlnVPzB09GiTf6EHgAy5WADJVCZtIiThwRJEqBrm6Whfsq9/k3/gnCH3C2RUhYcn7bSFIMnynH+HdC9OBepb6+RAuD3JCNGL4kPfUa6ewVhxDqY3ux9H4jkOraYZaIt4mxcoQfKSRfVK9LOmB5i3kuk5Wp12EYsTDsd4EZYC5nTC3EHiC4JzxfZ7yyH0ssEr5Xkq4Li1/69sfwWU28lqufGWna0eH23smy7aHuj5BqFECA1ronVFh/A/0ZLnZrRgIc8PqFkjI+Lt+NY5sk+W/4JD//Yl6mVCw/n0t0lUPMi2sC/G/ex0l2c6EoZa7Jav2WT6JLvOjNlJexT1ej0pnKJySzmNvnfj1Ji+8uiAjGWMhu+vxa8uCPbzkcs3/TP+WHNM7jd5CbU6Z9UySJwt1BtnXvbnLvU5bt0ttvcy5yGILthVFVC0VPOg0QrDBVvz/VYY/22Pv5eYH5cyQFaTsAtZglzxMkvZtVYcqXO/XEAlGkFFvIIPeNCRlzoQ7F7cMgSvkN8xMILj6pIYCW6f7kxsnVDHNao6vNP6Yvwa/84NvSUCTkFItFeWoMKMQYEBt8A55ZklpzmTz5dhJAaMon7a6GeUMoAzgwd0OU9RKXZArMSDiv2vgHArVoFdlcIgWNgQKOw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022075727099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fEVgvfaTEax2mmzgnrCgLZ53VwOZvCVPW/8/u7/8AKteUxdH/qBscvOjxrF5?=
 =?us-ascii?Q?aCXH53TWc4Sz6n+sDiITPZUtllwkYvzDHg8EiRAAkPu1zy7Nw84rpJl4pcpM?=
 =?us-ascii?Q?nH0UVUtz7Ipy7j6O5RbYCJgMQDubVrg4xF1y8q4AAntKqPIzi28JRhfb30/Y?=
 =?us-ascii?Q?qqMM3M5pM6Epjm+gVWoWGsEuC5BnpeNMciVX/XyEqGpUl4pkMMx8kN4arkPx?=
 =?us-ascii?Q?OkpLnd9pKO6yBKMpGSTezKIk8oR7M2FslSORmE4NlaPzlFh4NJnJTSb9e3qT?=
 =?us-ascii?Q?mBchQyTl9v+ZYjZM9Nf7DBBksIOsSLWBiPtU38DWfguwSqcICCbT+6baFi1C?=
 =?us-ascii?Q?SRaQGxnJGL46gLAAbPk0+ycqLOuLqewI99P+Yo2XlkRdM1ilCZ972GqzV9Sj?=
 =?us-ascii?Q?eYUPpzHp5nBanSzG55wocPeY27XA/xphd9p5Lc2yFtkWaC++mBcnNlatcuxU?=
 =?us-ascii?Q?FcQHwIKkPccXWu7QJUWyyRIQYWH+kFP/vWDf2KEXqytQaISy7fMS/0+1acJi?=
 =?us-ascii?Q?Xv42GHYuXxdnPyZ1zO/b8cKX9krDdag247k0NXAHH3StcmqReJcJVRx1JF5h?=
 =?us-ascii?Q?1pk+z08YfIfcwUG2ovEGA9ZIGPpHDd8Mo62Qgxged6ozgV4/mIq+o5nlrKRa?=
 =?us-ascii?Q?pVeU0ohnLMTftDoQkaJNSDyOauyah0WOkUdMJy10ho79nTIBtycVWqMNHckw?=
 =?us-ascii?Q?AzGO/qi3k2UpgkDeJaUq4Jq8ApyZW+1Uq3V6alUznDxtavTsDRQy/zUM0A6+?=
 =?us-ascii?Q?s6uGC9DWaA8cEwsNGo76o58gZhRFhneYjMGbnJWtpD1UY0rGY14mHgJM5sY+?=
 =?us-ascii?Q?T6aeCkEmm7WT9TBjT5wEnE5a08E+LumhSj/7xoc8vmF6CI0tjhqDLwfsXMGL?=
 =?us-ascii?Q?Rd9vyIs0HCVwhMmE5lS7l6X1LvHCFt2XHa1K22c1PZ/hPbqqntY+alF6reOU?=
 =?us-ascii?Q?oes9FlwMHJhvkgSLBrUwXdNcm8e29l0dz3bCNun4wRCYwUl47T+NVsslPTi7?=
 =?us-ascii?Q?GmOACc6G3HtRs6FXFnDkvFxeFO/Ahy9DZksEwvhYNRDxNxrgZHIGP/Uvl8sv?=
 =?us-ascii?Q?dtKVZ819WiX/mcWeW030UVBsKmpRFzx1FY4N0OOUMPwc5xXbTrEdPWtqt5/y?=
 =?us-ascii?Q?g+h1lzQ5RWcR0EkHWFcVyR6MX5lFxSdT5NHy9xVRdO1sU/YHx9Noipm7wa9s?=
 =?us-ascii?Q?lXmgBotFrDKeDXuOTgV5TYtIvIGKgxi6FI1Z5Wyg+jPV5KDml4m6/YFgdYap?=
 =?us-ascii?Q?4xlqLDUQiFmjmS+9c0aDlVlmTzDqUjKrjb6rOxolCg5NfEbrAuzsUTzFcCYE?=
 =?us-ascii?Q?dRhW5y9ukigHv7XAOdFIBK5IQQUVTAmFvezlCSGh9C+NfmhZFAXiYg3CtXuR?=
 =?us-ascii?Q?XOSOccG9kbhVviEVVJxWFDUmxALvnVF/EWR91FxeJ7VcSt0QBNyJTGAcRNLd?=
 =?us-ascii?Q?H8tSDTrwxI2vEz8zrfkOjIpwyvnMCR+0bKvkqOPx5O+Ic0iRrFqp9m8/LS6e?=
 =?us-ascii?Q?3DI4Gr1GhjIgvH9SeevlkKlr4+Mkj7xFVkKfV62k3QcGfVR0qLrXSnbxkMl0?=
 =?us-ascii?Q?ctlBx/ArlJfmgcsFfH6szQBVojd+/056Qg7/cpGvNXV3sW3aY9D2UPPW+NcA?=
 =?us-ascii?Q?eG0+/Tb70VzlwSv66xXJcsY8IWZdeAvUwwRdJ6X4rli/VQE4TaDZ5PXJQ9bo?=
 =?us-ascii?Q?P/0x6aowVRMfjiXP9DqP77Hp2sDGIZo6Nve2RoLAByX3z3fz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4405fb1-02c4-46d7-4e0e-08df6521b554
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 20:32:36.1541
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Tgb2OjIsKWmGhhJshOGQrZJ7J9E8dMSPqv1Vg9snDtQM9EMacMpnZ4Q5+cVPNfHo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9715

On Thu, Dec 17, 2026 at 11:02:29AM +0000, Lee Jones wrote:
> On Wed, 09 Dec 2026, Jason Gunthorpe wrote:
> 
> > This is an in-kernel API we don't validate in kernel users are using
> > it correctly on a fast path like this. If we did mis-using a kapi
> > should be flagged with a WARN_ON assertion to cover the function call
> > invarient.
> >
> > If there is a real issue here it is outside this function...
> 
> Isn't this reachable directly from userspace via uverbs?
> 
> bnxt_re sets:
> 
>   .post_srq_recv = bnxt_re_post_srq_recv
> 
> ... which exposes:
> 
>   IB_USER_VERBS_CMD_POST_SRQ_RECV -> ib_uverbs_post_srq_recv()

There is a bitmask ib_device::uverbs_cmd_mask and
IB_USER_VERBS_CMD_POST_SRQ_RECV is never set for it, so this path is
blocked by the core code.

Jason
