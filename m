Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841848;
	b=kGGzahF315+4uDUAw3s2d6kU6aRaElN7+SpmuSAuEkaXBvaTCuVp27PCXBBBJBp8a+qE
	 Qi7kKS8YWRkK2XWbuuolCb0mg8Ai35XiLfoLooPwRmmDLq8pLmZ+G5HbNmc/LbMCl1f8w
	 imHnDAuGiNJ2zpV5tDLc1VIi+3wXetizODCLczc/+cCS72PSlOvm+cKnrlO5Wr8LgXmm2
	 Xryx3LP8F3zcOhcb1u69lIHEATjBP0WfTcmbQD3Y5/KxCm8h0IKoiSkHvcZ01N00zO+5p
	 rlLkk9rLXQ6WY4kv/RruD6AXJnHm9qinqS1+GCAg0+FdRqlJOxZuHWbflDfzq972Jig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841848;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jMeIpyZfUbDyvSCzYM8YguSR3pRjvxn4y/FpLQMTcyU=;
	b=jhmsdmGud9dfBlbzWayV1VPIS/2mklNUn3GjPHW7C3KUATmQA5gp7TBxqh2DSAsXTif2
	 /UEVkzeTvxeIpEL0SQJiODtdyfTBbyKZStt7UiQJs5nyvOEA8MOAxf0eNTzVpwcGSXnLr
	 ydkvStTpFebM/I7RlTENJiy3CMvnuboJiR1x1bOknQMm5cI+l0oEzh77slnpPoEY3TMuf
	 fIHcw/TBOXAhSjOMzqQIbkO9vCoafw9C1WGaku4xVLDETvotyiL5vP7WoDo/83gdr7+S2
	 3/K6yN433GCN5RASAJOqf/IrBVwMjOfitw42tNsanFMKKdtrP/igPwCyQtUrJ/fTNAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kIrjlHPN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.69
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010069.outbound.protection.outlook.com [52.101.85.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E187F606A31A;
	Wed,  9 Dec 2026 18:44:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E187F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kIrjlHPN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ysOwjOc86s7ncYbgaKC//lUfVhTAIAPuwgYVYBm1rZ37mivTvWr6sq/TaT+tG6FshdqkKG6IHdrgp6mnNmY0E1/Syqo/hN1No0ttqtVeP57DHs65k00iye87mk4KbZx3OQ5vmVYhfSxGTEgqbiQDMQOW3LhDxJ0LArElbrt+hbOF6R2KWlDhzx/85yNCCA9ritNSOaO2mv/JmEbts1Abq6dscQ1WmNMpudmYd2gqUjwn7OQgcCScHkSdbBrbow4NbPnXntt35sv/9FK4OJMUpSKyfxa5DlIPNpqTSLVTZdQXE68828ZRiFyLtxLzqNmThmXvt0o+huqnhObBVxUXGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jMeIpyZfUbDyvSCzYM8YguSR3pRjvxn4y/FpLQMTcyU=;
 b=nS2YHNUMtiRaziTP5hf8kxQnuh3ce+5w58U9p4xneP9qWYSsdEXU43UkEhVJPdcjY8wgCMh36sTHYxMKCCAVV4bn4F3gbJmuhg7SpHqHFto5SlcecHzlNbuiGOyDUTvuo1bQmdKdMStTRbCdgyBZPiv7t2rKvhnnHe5BvO4Y2gnSzeIlqVsaUWMtpsbFZsZ+cNeG3M0VsiwpklFZXz+4Fz9yH8XXKE9ynNxKayW9pk09vnPlA3sHEWCebusQgttu1h7+sj3V14k2dbX7igmJTpkn4Noh3tJ33iOuhm+1D7OQmqV9L9BmLHTkOt+iviaI6YsYmeCqbFIGr23WAMYQZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jMeIpyZfUbDyvSCzYM8YguSR3pRjvxn4y/FpLQMTcyU=;
 b=kIrjlHPNQ96+srdoQrPRDuqow8xndIZsYYUpeeIHdt34McIiEYuZabkVRd+IszKOs++PkYe8h3eumpO2ekKiS2VGzKW2EpQzqPwTfnmd02sd6KSpK//kf1pXHEw73FGBQolkgCIneiQhdp5MTc2sSOORt6pMTD+RA18Q6q1vxKmSAq2r0Nzk82w7cDkX9V2kPOTnJnVMYojNgbFkJJtg3iXJSMbwNLtYm+E2z8OLsnTz0AnXdEf7Y/68NU1ubSAOGFRDs2OYTURr1yq/2ZsZyLP1f/37ErMD0GOQgAnAYl15gmoawYsZesuapAKGvKCPgvHJ1HWOwvxsLnmBJCY6eg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV8PR12MB9081.namprd12.prod.outlook.com
 (2603:10b6:408:188::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 18:44:04 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:44:04 +0000
Date: Wed, 9 Dec 2026 14:44:03 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Zhiyue Qiu <zhiyueqiu@microsoft.com>
Cc: Leon Romanovsky <leon@kernel.org>,
	Konstantin Taranov <kotaranov@microsoft.com>,
	Wei Hu <weh@microsoft.com>, Long Li <longli@microsoft.com>,
	Snehal Sanghvi <snsanghvi@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Dexuan Cui <DECUI@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
	Manish Awasthi <mawasthi@linux.microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH rdma-next v4] RDMA/mana_ib: Enable RDMA devices on the
 CDX bus
Message-ID: <20261209184403.GA1849812@nvidia.com>
References: <DS4PR21MB5909177EA9D30209A0043DA3BE562@DS4PR21MB5909.namprd21.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DS4PR21MB5909177EA9D30209A0043DA3BE562@DS4PR21MB5909.namprd21.prod.outlook.com>
X-ClientProxiedBy: YT3PR01CA0117.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:85::35) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV8PR12MB9081:EE_
X-MS-Office365-Filtering-Correlation-Id: ef5f9fe3-6c7f-417f-3dfd-08df56246625
X-LD-Processed: 43083d15-7273-40c1-b7db-39efd9ccc17a,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|11063799006|18002099003|22082099003|3023799007|10067099003|261028144727099003|261022105027099003|56012099006|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	WGNYhp8F9cBb8GuB/yXaXqGT7OvWoReOjb+lUhdnLC17bX9vszntplXqa6CN9R6lyTxFlGtWzarjZ6L2/ZF7Q1UQYAq5HXTrAk5bNudhDD9IulQIKLNZBWEPTA7NPs5HNKnPL3OFDJ5gIkozAMbZF1aUpRMo/gU2l30dWncRLsp0tGYAgVb8WqKJMYCTy3rNqV6BQxkMEcnZQ78sU8KAgGXIY+2iF6CFz5vS+oYQzqNF+mSyabb+KsInnBEGPvJpTE4UEpC7jBJaasyjMZUEyJwl4suIK8EF10HbKFZA+od0qvBjlhCXFiceFETdtNsDjH0WYB5WNyi5fqSG3hmoECfIKM9k3roedO4TtP+TbYqsojWSxOjpQnmuJQ4LBsxaof/MhXTb6icLWxsqywL3lxb9XxiWKiZpaW2wKi4PXODNrEr4G8uARCeiZk193T6lEXrDkpFKBgXdReWIpZhHkce2UuXQWjJEL2WtNQ4jO4u5Ffvz8YgXYJ5reNQ1te0Z6Q0TBUWyoml/4PjdBpESDiT9sLY5UBwiUJW6o138DeYHsngOv2mqlNApVt7yzKrrw4VoXgbBGJvEmhFxacDx2O+9O/62i6GG1erAco+wKAOKFEF2OJsNA6793gdV9Y8ANemhesGDFvMfMzVJAy899u8DbaH3Bsdu8Bdfkmry8C0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(11063799006)(18002099003)(22082099003)(3023799007)(10067099003)(261028144727099003)(261022105027099003)(56012099006)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?M0lap7mwL6K8riIGxFPKG6EJp0wq+GGPqxexvo4OCbwRnbajuAqXjGH5Ee/i?=
 =?us-ascii?Q?597GICgD4p7JGrMvXlEPRZoErP9i6bl/BsWuy4vYAj3TUh2IrXIisEqEkElG?=
 =?us-ascii?Q?Rb3Ws30sRowQSuQ8maXxwPkTsrT8ojHcABUoWXb/1529s6k5fOtPoBGTq5fw?=
 =?us-ascii?Q?uFX99nkF0q7isOXUI7A74kezbcsnIf6idJXZKGcTh9cPupxuVS/5DcLFPZM3?=
 =?us-ascii?Q?V0nOXHoURmleu7kCZqDKuN+K27PTFcK7gI5MEOp7+wn8P9N9kOxhBjiMEwK3?=
 =?us-ascii?Q?i1TuENqW+dhrHz11xVTSknXsljSFL5+iZEUDQpMmnOJIOlx5a48IfJhNtpDx?=
 =?us-ascii?Q?E9ExEUApynOU2U5Eh2g9f93PZz6TyNPedh6juniwc+HZIWwbgrlx54qSxKZs?=
 =?us-ascii?Q?ozp4ipqK+1ZdMECtd9kied55JC9VMDy+A6rtUIAQzOjB40JkLXn8zWbDZgTg?=
 =?us-ascii?Q?82bwRSpvkAFrrhzljlwHzUx9D4PdMGK4irJWgLhNI8eF8KlcONHm5/evxW/Q?=
 =?us-ascii?Q?PGqFQdQjJ/dGJNud/o3kZMFRrs/BugOL5N72IS6y1V+NqvH3NJCwiRJjAMJv?=
 =?us-ascii?Q?cFwchYIqhRKw8gciE1yD5oNdYBgOR1ET4oP+aZ+8oaH1KSTEf1ANY08I8/sx?=
 =?us-ascii?Q?bBButa1XeADdyoHE+qbJq8AHw5ZlF1NUSZP0vAO4nLju5yQnOBuIIQmn+ISp?=
 =?us-ascii?Q?FGjHYzwpDA/icgLH8RS0zyeLsMXlkRqaDL6+td3NhqUHO8HYK/nzZWBwSTPU?=
 =?us-ascii?Q?Zh7P68XOFIxOlmhgHTSGopm93M1sktIhiqd1Bzqtcnhcmp5CSG4G7k+Ci51M?=
 =?us-ascii?Q?1RcPgAhSOW3hnDz+wR3pHPtAs6Y1vLtNeQwlbdJz/k62t3fm9XSlKNAMxyp5?=
 =?us-ascii?Q?3ChDIcxd7/9RfGNhzPGHf7pTfioDha+ANRe9f8CIl38Ug6FRFt40krDnviZ8?=
 =?us-ascii?Q?dU7bxHluop/l0eBSM2/gM2vBA6AMmClIyNZu8budtRXnzVjdeT9oNjXRgbPz?=
 =?us-ascii?Q?IBZQ/BraA5Evk+wb5E+Qxu+1j5nUhW66zKPegXA82QrQfz27X7MYcLRbR39A?=
 =?us-ascii?Q?tl61rS0id1GCfumLuC70R1ZjHuLV1XDbWrMwi151YA/nJFK0ZOTssLVtgj3r?=
 =?us-ascii?Q?ioTPRNsXfTw+3xWAiDXp3JR7Cqbn2FKR9aM1LOqgEpkuxukCJtSTvYoEgVBS?=
 =?us-ascii?Q?0eepY24311FhNSg4UnDOqmJcY2WmF8mDOukTZb2u91c0r4ZRB/uQTTD1EpIe?=
 =?us-ascii?Q?45PTipFXhb2Dj5YDl74Jcr0AK6bYPtN14XsfWjVdx6YI9Y/BCF6szwYuEmKY?=
 =?us-ascii?Q?LUBprqT4dtDHnVS2x3LALY5XO48eCVKL98hroLo0vZHRcTd64deD5xXvK5OG?=
 =?us-ascii?Q?XQW46ixtP9GfuHtSXx0iuyei2mQtxmtSSFxcHrr6fD+v0ZGFAPOaY8KHkQNn?=
 =?us-ascii?Q?4AsREMPaizcm98FnukY5CLtNv2rnLacs45pRMpUF60/H14gjbvr+47GE+n9b?=
 =?us-ascii?Q?4ynxyBme7ZfzCy2q9jtE+ic1+F+2cB6Gvsa76EiaulOd7TqUqYptQWxOJ2vk?=
 =?us-ascii?Q?ZeyvH8Qz5W7gFVLpmAPiGLmykhrnBOdGOx2Ime72BWBbN6Wsp3kWVVSnloqx?=
 =?us-ascii?Q?5Huf+CHBQxZk4YnwNEijWYDm/Jm0dvuq4BvCRex0tmvv5gJJI7FXy+373dMv?=
 =?us-ascii?Q?wPWmI/d1Ui4qbBerbZdiCoSJew32Bgs3HQlXrAIY8nq5SEoz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ef5f9fe3-6c7f-417f-3dfd-08df56246625
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:44:04.4157
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ac1Xuatk5nYtnwOijwmZO6/Pr20R60xRGDzujykABcNiKuoKG0eXvCTTlV7l8Gj4
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9081

On Tue, Dec 08, 2026 at 12:45:30AM +0000, Zhiyue Qiu wrote:
> @@ -241,6 +216,34 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_dev)
>  	gc->bar0_va = bar0_va;
>  	gc->dev = &cdx_dev->dev;
>  	gc->bus_ops = &mana_cdx_bus_ops;
> +	/* The CDX bus does not provide DMA parameters */
> +	gc->dev->dma_parms = kzalloc_obj(*gc->dev->dma_parms);
> +	if (!gc->dev->dma_parms) {

This does not seem right, if you are going to have your own bus then
it should work properly not require drivers to populate this?

> +	/* Constrain the device to 32-bit DMA addresses, for both the MSI
> +	 * doorbells and the data path buffers, and never widen it afterwards.
> +	 *
> +	 * The MSI doorbell address has to land within the low 4GB. The data
> +	 * path carries a second constraint: the device does not perform
> +	 * writes to the final page of the 48-bit IOVA window, and

Wow, a remarkable amount of HW defects :(

Jason
