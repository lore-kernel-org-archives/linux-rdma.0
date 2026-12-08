Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773719;
	b=EGjpoZ/Sucr2Nr92QEGmAnHV+bTiBkMEHLSEH5kcyFAT/+32iZnu6PQahpSkGgdr6JXT
	 gCxQe8ZhCXWh2PN1GxQsUpfyg78cLodOx0xjyFeA6HoR6I8opvHrTxA466ltBytkMWSC6
	 D0LmmT71+7dH943ocIrS2KFLDPOOeokNkR6lW2rTRppW/xlK5hfz9WsRO1E5dIHJegg/q
	 cxzyqdmtC+clwdrP/AoBHXfBTETCd4jQqBx4an3IA88Rvku6cpHGPZbWA5hbb10l+CMjg
	 gNrN9CAue8Tz8jCyRpqo3Z/l2At4dl9OeSKU5WlikHdmNn7caCvMyeoPeXz9WZ9QwSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773719;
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
	bh=ujXOuL3sdp+F8wvgt9QuMGgUrV2HrVYZ/qK73QaqPgo=;
	b=YTjELKzdCkLnHc0V8zmRn2V6dmupdTHmF/Tt+P2zj2S71kOmwHayGzuM43sHcf76yBMc
	 4oSsoSYLHYoGeoHEcDXHSu7qwGXkHifaq3XqQ4JsW2u4BHOZ1f+XuKiuMU0hwAfhoX6GE
	 OmQTAVibR1xLssHlnhwPzc/13n7gwH/XFvb3KEcDSyCxNyLHBsxzB+geYhJwOxU1DTRO2
	 Q31l6R50FdMwds5o5cwmVodwgkBpeDlvl9qXLMgAGpoEPj4dbjFv2sAXPEVypg9CoRnEA
	 eGbww6/IgGzRQWEc6Rh3u2i0EMrZqupJq+TCsnfeDuzmICYUBnBxYAdW/8Dbk1m8CdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tM0HUgfo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.63
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010063.outbound.protection.outlook.com [52.101.56.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837D7606A31D;
	Tue,  8 Dec 2026 23:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 837D7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=tM0HUgfo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VMSE9vlGIpykY+33lrh/wF1X7r6T3sIgq+RXxSP5pizhXMqPF9HUpIP9wD1FmUyoAtsRpye8lNeex4QwlsPsBswCdkkWxkX3DTW9d6VkJ00hDR99xubfU6LOabDywOt8q73M5cGLGx+V8iElaGoPTTTyolbfYTf90tmnVY2FDFoQoA2mce3DcanULoeXCQGCBEHPbneQ0kctxysTqudUh6MnIz9Yc7cBocfmEtdmsISQD8hF1FlmFFGukI4AIpObF/tafzgEG4g/dvGxqny8q/qMXC5LvZZ0kydiga51zQtl/W5S5yjWqJD8gERLVWe+DOMDVeEQZdVHsotRQlTTsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ujXOuL3sdp+F8wvgt9QuMGgUrV2HrVYZ/qK73QaqPgo=;
 b=Wz7YgHxDAfja/sTmncnfvtVbb00eIL8j8Tapis6wbcgy2jGSvwPJHeTzLodrof5h5DKwWFjSEV0Z2X8wkFj5rRpAGXZce+7Zqinp/kXEDTrkewvw30cGgJ9cg1EFwnZOfiN0l1khIHm6D5JnzLxyn4mCRFZN0KbtuWFqYKyODMRe/PLI7gGOKqG43SnB5n2Jm7e05dboj4NlQUYgDr9iQcTLxIAI+yVSo/4HKvya8vCPd5HSzbFjiMr3mAMnP1/O7y0ENHis4V1qX/e50W3vJd9EMGFpfhnY+D1he8SHCX/qgOj+bGTvA7iYq5Hvxl1VFO3uYeU3SROgZV//J/J2Qw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ujXOuL3sdp+F8wvgt9QuMGgUrV2HrVYZ/qK73QaqPgo=;
 b=tM0HUgfo9V9qPskXpYvLQzAcv9nCAoCcVzbRrdl1Mz9HJ5d2QbKfR/CdDStH8n09KXY90mjuy2k2DJt4XV7nw+mr5K7+yhVNJeJLWGqDZKaDvs9KnDkE5qC797fO89AHX+viqmqNumeReHfvss08Ls+KWv74zEdkMkUIjJY9A3ibgwoAlN7HkOyATfq7Z1c8wV0Mn3+xJ+8gZlU7olKi8He/IhIDK5T+OxZX562YhE+ylDIufsFDA86UeN8xj6bnPfaubrXrwkve2rygEtiKNP5PSA2oFKacvU86sXD/ffoXYqnntd4xg5BOeFFcorpY44YGta6ndwE2wqhmPx3lvg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by IA3PR12MB246477.namprd12.prod.outlook.com
 (2603:10b6:208:70e::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 23:48:36 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 23:48:36 +0000
Date: Tue, 8 Dec 2026 19:48:35 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Cheng Xu <chengyou@linux.alibaba.com>,
	Kai Shen <kaishen@linux.alibaba.com>,
	Leon Romanovsky <leon@kernel.org>, linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] RDMA/erdma: free common IRQ before destroying CMDQ and
 AEQ
Message-ID: <20261208234835.GD1253517@nvidia.com>
References: <20261206084019.4331-1-zihengw03@163.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206084019.4331-1-zihengw03@163.com>
X-ClientProxiedBy: YT2PR01CA0012.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:38::17) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|IA3PR12MB246477:EE_
X-MS-Office365-Filtering-Correlation-Id: 2666164d-a537-4012-cd29-08df5585c680
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|10067099003|261102123227099003|261022105027099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	dp27efHj1M8OsfVU8Z/UnuDB77A84RFwnzlnX5MDE0k3tSj6gmHqIUVVgFVwgeGc2FLuxXVHKhYUoK5uYKs3L+H9hguZxaNB1sWPbYhID55v+EJ8p0VisJ7C2obZlh3SNWgRkAwir8OJ7iCVvSRXmpIQcSsxAdvKJaWzJgQRQLl8+beRu1qtYJIx4F/3nvJvHgaQtTddm8f81fEDHgQzY6h0LqVB3eMVlJvIT3sxZcpfFbssy6YqHgOOr1lsPCpjuehJMgCX+1bNzl0iZkuc5OhFvg3YvYfiZ6MBVqmC4lIIXfxDB6sE27dEUPtDzXOodseouVWJtoQo8iSRGFkZx0KafGRtYT1GONTNQO8LW12gEW1oLWawA4F/3+8Xg5ZgwAveVj+c6xOULiTkQUkERJwz+pekSvlpGMkMj3BT0FrwfDAegOS8p1TmSVsrioeD4vrclh/DB+xrGJVgOz0rtir2ziwe7SYi0R7V7bmFUUFF8d8rQYRMM+reVRY/r8coYuG1KrG/pRXLGhFjIyA8IrZML2bFyEvkI4BXRCip2Sl8JbGxpWUFZLJIC8bpTayi9HC/pLLir3rCXJIliHgMpr3Yv/7yBqxxZLAHl8+TFi/PFpjZh2ZNooyLgOQ1nDcRSO0G+XowKoRTcF2aNnGF9a+mF6kqruM3k8wDU3VZlnM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(261022105027099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?19e/jdGTx47cyj1WkfIpOk2XcKcOfcuUNbEEnYd2JrNsorRjuRlzEN53M/2H?=
 =?us-ascii?Q?g8ad/Pv03oGgTGF7lrPpHMIS62UnipR+ppEKX0RV/ROBoghc/GYqNzfJVdX4?=
 =?us-ascii?Q?nz/aIi8RlBru3HMD/NtuTdPj7Tc3e5IW7KX6KnMJMTlyY+QTzIQKckZTGsXS?=
 =?us-ascii?Q?UJLialQ0eVzNMKfn9yXKwTQTgs9cjBgTAam7E3UYzTDwgApRiTVvfefHrT4c?=
 =?us-ascii?Q?W8utlktIa1ILhgjWLnw7HZfBC3zw+6sxwcelAftL1zbWtjtF3kLRkLvrLdBJ?=
 =?us-ascii?Q?BBmUhQpisrkK21y1aUYM0yvp6Lt5j3strfdUUkLz1Ml8rpGMkh451a6S42BQ?=
 =?us-ascii?Q?audPQdHvYBTZ80+w3Z6vlbWbhZS6liy7YrNRnUCxCFZLD+TUS1QzlQ9xArGA?=
 =?us-ascii?Q?tg2iM32Dt3h8ebWMVZNZlsRYOi/QVMUC6rFxSWtD7AaSXEpgafZlWM/Idq2J?=
 =?us-ascii?Q?Gle0wzkkMQbWvxNRV+0OoRt0K87iyq29JDwPS6B/xFG2dJaYKDyAomtcqcp7?=
 =?us-ascii?Q?ErT3YnZoFaKCnG7AIHpqNUbRQlY/aa9yniviZO8sTII8OKcW4XO7SWQgdBJt?=
 =?us-ascii?Q?fgeRxwIndKzcwg5lXjo5AzO88JsyqX4DUZoH2rVU1Iq3KWNCdCnSjmoWVGXe?=
 =?us-ascii?Q?IhdYvvOJMzKHmmnJLixXWVP4zjfV2ZKty+KNQLsujSYKz/QUv8PkOlFwSfnR?=
 =?us-ascii?Q?1jz30qqaoxuhAgY9wyqFraWQZwX1rJk0hBO+Ni7gJVaRtTD7v1b/aV6OYeDe?=
 =?us-ascii?Q?8fbmZ4v7sZY0/QmcoAJKr/R2sLN/y2FQjKGTN5XBOUpMmVL35ICrBbvcR2g0?=
 =?us-ascii?Q?j6rPJVRF8FO88EfAJqdN5G5sCMd2W/vOd7g8+Ssvm22dJkz9bpp3yXiKVcUO?=
 =?us-ascii?Q?ovoh0awJoCC5EWkF8hpn2pUehoaiKwr93KwXQtMzy+scE7/qSCQ6uMpJQiIf?=
 =?us-ascii?Q?axW6sL/WDBMXDxfcg+U7lRiXBt+BjE+5MffN1FYj7zddvYQ7fGu640Gd2dFz?=
 =?us-ascii?Q?W/8VQSE+qqSQzJ4/X1gukcV6veXGx0OK8rNvAbXpEEzPjq6jQPx2D2GDmr/3?=
 =?us-ascii?Q?njoMlpq6ugmaN4HLZnk85S0srYXXcMks9Ky6DiipAJyIAqbDqtgQg3sjPHyz?=
 =?us-ascii?Q?2yvP3K+bMqkpLcBU9m/Cz/AgBeHbPMwBIxaN178WXMCUXMM/sYn7SA++511O?=
 =?us-ascii?Q?A5OB5mDS1SYGBmtSk8N1VxDUTvBCc6wLbA3dXRuyG4VUhe83oW5m6FSCdtvN?=
 =?us-ascii?Q?d8gfpFVtQX63qVjmIEk1dAciKDCjM/PKY2BsfXwKzL2u8d2m5itdCsnbcsYx?=
 =?us-ascii?Q?ip4KsQFUxJ1er3yHl9PNC4KnJkxy9vEIPSNLdDZBM1CUvh0ze2UECZmFVXbX?=
 =?us-ascii?Q?jRX7xlzo6QPNKGi4pcYRrDSluZqeSdPi+Hh6fcDbP4IFqsW/bRnL7NAmKsm7?=
 =?us-ascii?Q?JBlxUPXsS8R5U2zT+xO0VlVwUJjI21VoR3yQQk1NBuhwvDmnTudkan1iTH5+?=
 =?us-ascii?Q?X+kMWDoGC8guve5VgPQn+N75xSE/TJnD2qKUy0BUr3C3t3p/N1os2T+djO90?=
 =?us-ascii?Q?g0vRAEo0a533aVoTCdRkfuvN5qrpTjvzfC0AscWbk9j74VLA56BLI/n84DPH?=
 =?us-ascii?Q?0zTxjFHn7dZBnws+yfXjzNOPat4xeUlCCx3hjcXVdgjhovWJtVBH8/eMAYMK?=
 =?us-ascii?Q?9zZdlAh5WxhFdl7ihI8cfqzVb3+wPA2jcWl3/PTI2xsu179R?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2666164d-a537-4012-cd29-08df5585c680
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 23:48:36.0211
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jdtLkpBq26ezgXw147OpdNm4oVklTseBiKLhxDlzskd/gB3+DaO9qTAFezW6BOh+
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB246477

On Sun, Dec 06, 2026 at 04:40:19PM +0800, Ziheng Wei wrote:
> erdma_remove_dev() and the error unwind path of erdma_probe_dev() call
> erdma_cmdq_destroy() and erdma_eq_destroy(dev, &dev->aeq) before
> erdma_comm_irq_uninit().  Because erdma_hw_reset() does not wait for an
> already in-flight erdma_comm_irq_handler() to finish, freeing the CMDQ
> and AEQ DMA rings before free_irq() can cause a use-after-free in
> erdma_cmdq_completion_handler() or erdma_aeq_event_handler().
> 
> Similarly, erdma_probe_dev() requests the common IRQ before initializing
> the AEQ and CMDQ.
> 
> Request the common IRQ after initializing the AEQ and CMDQ, and call
> erdma_comm_irq_uninit() before destroying the CMDQ and AEQ in both
> erdma_probe_dev() error unwind and erdma_remove_dev().
> 
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
> 
> Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>
> Reviewed-by: Cheng Xu <chengyou@linux.alibaba.com>
> ---
>  drivers/infiniband/hw/erdma/erdma_main.c | 20 ++++++++++----------
>  1 file changed, 10 insertions(+), 10 deletions(-)

Applied to for-next, thanks

Jason
