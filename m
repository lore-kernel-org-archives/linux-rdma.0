Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841621;
	b=M7i8o3+uwUBsP5DjLK4ZkUrnaZjl+KVZJwKQCasLxSy4+tvymH79pZ2uGm1RZOt+tFEZ
	 BzV0ItqYpPKlsp+o43l33VLWZb4cQlTphL8N9F8S9QtNd/PIIp8AILpXZ5dhXIi3u4cRS
	 iytgOlFoANJVk+afOLNtIYi98/q7qjX6UxQZNos2S69zo2vwl/hnk1qO0ePp7nr5tirQ9
	 S1E5HOHPk5Xyd2Hc6oU1blJFX9n6zF27PBnX0ZTiin94NEEuMH5XSX0CMIXwbnYDBztLE
	 wzr9+ljAJXfQWprPQGqZW+1sxxt7Nl5SYtPxtncc4FC9auQ1Iw2GDPKaCaq2Khv9EMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841621;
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
	bh=KQQzRBNqpTa1TsSBFi7JFKttRJ7No/FUUlh9Ohq7YJc=;
	b=SiLqN87nAhvZ3AF683R/KLjFSb77JXk49JGjZKof1YS/0Mi9S8RCqmTcvk/KnpoUQ6VD
	 1QlA83M4+vXqDRFgWDsRKfSpF+nhEro+VaI3tKLQG8z5js91neQr/HZxDHFhyOkcm77+5
	 yDtpROa8wMuURnw3F6eDBJxI5nVZG1x79OFFBZ7dNFTK8Bx16XgTvMLuS4NShVojnD4fq
	 YFa1+9v3KD/HQ8IzcVXCBWi4miwvJHyDYPlJpDqp5voLyg1xH8+LIyJLhR+YgbwQjAdue
	 UQzMD77KLTYo7PonK658c00mEeNUzx5jmWvRXnI1vH1fGYwfTuoDyCKN9E2mRJfZy6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ELP89sv9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.11
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013011.outbound.protection.outlook.com [40.93.201.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85742606A681
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 18:40:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85742606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ELP89sv9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jpK867vQzH5TFk9mGvMWOKJB3UnwHghH1dUSAa9jniucWqzp78wmoBMV6aG5i14yk0cqbdOvGj9o6EEGvDNtXqbrh2lqZD5IvyAT9cDVxYcIda0EwVPHvc/cRWb01ewsYexTwPtA4jEazOnH+3fiq7DPVrQk3YlwJX8lkaIWil1RnzsIF6StdaGmMJ03IEXKxmO37rH/ADoL3iRiZG0rQltwKqf9HpsLfZ43ckNJB9TAvHcKkAmqaBdSlezkTk3qmFWNHk8hNdZjhbCpl+J8q2j31gZsPQDB8UAkgEdZVVQmKHw/iqJrAonEN99l2DhRMabugTJMNmLCtBrbvRo22A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KQQzRBNqpTa1TsSBFi7JFKttRJ7No/FUUlh9Ohq7YJc=;
 b=V+aRwyvUj2s9fAUst+LGPng97MUZCjxmlKnn0DIywz6qxswE1Aqvbn4gRVV82KlpF+lBIPcs1G4lbEOsHGK6mN4kDS5cCACQaejbGlaB4kSXvqzCqSWIPKxYyGTaD0Zg/Jn0UJHY/Hb0cKpsnDDn/g+QK8Kd96QMuqzXd3nJJxjgu4ilS5c5kbdOBLUGkQt+wE8cE0KAK1GFj8x7gwlLUrBjDxny2PrHTbAwM1fx7cclHt68pyi14swgVzu8lb9a0CW/uJRoFp9TO6puVD7TT0jFrbAi7ceJGKKIQjq6hf4HTBoRAKnx7wzkaXIWCU+MlwWsQcIICATbbCG2DS+CMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KQQzRBNqpTa1TsSBFi7JFKttRJ7No/FUUlh9Ohq7YJc=;
 b=ELP89sv9yH8asrGEis/bpzNqWrSTUqNMwDyrSwRrzn5tqrHmjVxvJ0BTpWyOZoJAj67St9+/ypAEfI4rM1XMLTZ1vUMevmmlkkuaO9isxdrhC7OLkrH5WTZo+psFG1DpplXpWRcy19vsiUsvUUm3djZ+vtPL/wZ3vniQ7npRiLKJUm/tPXT0fTo2QidofB9RLQUjlrvzp3fVP1soIXhLEOaG07+ixxsDuaPdmsTCyyMYGRMKr6IWN18H9o5IB3oQxtowx3br5Yxc+819AHfiyyKxXhqmfLPZE3UQoELy/6uLCS3cZqU7Cv/F/INWrYD6jattSkVeEC/4MVsdfvpxGg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV8PR12MB9081.namprd12.prod.outlook.com
 (2603:10b6:408:188::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Wed, 9 Dec
 2026 18:40:14 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:40:14 +0000
Date: Wed, 9 Dec 2026 14:40:13 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Dezhen Lu <dezhen.lu@student.uni-tuebingen.de>
Cc: linux-rdma@vger.kernel.org, Vlad Dumitrescu <vdumitrescu@nvidia.com>
Subject: Re: [PATCH rdma-core 0/2] rdma_topo: Fix two tracebacks around VPD
 handling
Message-ID: <20261209184013.GA1848820@nvidia.com>
References: <20261204103124.55569-1-dezhen.lu@student.uni-tuebingen.de>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261204103124.55569-1-dezhen.lu@student.uni-tuebingen.de>
X-ClientProxiedBy: YT4P288CA0022.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d4::20) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 4f81079c-e8e6-4c88-e981-08df5623dd09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|11063799006|5023799004|6133799003|18002099003|22082099003|10067099003|261028144727099003|261022105027099003|56012099006|261026121527099003|261021135927099003|261021121427099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	A914djlkW6TWxtMf4g02Xxh/RZ42HSkWaMckKP4kzvEh7SD1kXu+JiC7g6/qkh6X3N2MVaeRN/sfLtE5VrPs8OHyTZOLSoHOBoS0pu9Ztw1jd6FNR6wk/4d8WjDcv7mRP04IGS38f2GL5WU5Wg4pnP6835l98QdqwChyHdLDnPc9uOdyEvzjGZhVn2eGONTelmY5PvftGULn1Vf/HxF1krw4BiTER8OHl7j2/sryoAPphU/F0ZtT8Xtdd0I5O75GSwxIvftF9ofWhtuBWM6zA5MpW56Jc4wLsXno/Xl4UXYYxbnaPpd24owHXtYmhh6fIxfvUVDCQenjCCpmeiwPfHkC3a3IJaGFvCudaaiP1+AaxBaB6mkEBfVD80s90G1QReiz6HQR2KaQNs7I2eOWgqmxMsJX/IUoYjjflgkiLsbHXcmmjNniTPqfW+ETQTjrL/q54RE/UMRQ4IupfzZ8/PDXuIMOxMrc5+lqs5U6aKdSH+biu2EZaiN2sJteDVAIyns8DPUq2V5b63dVuHLp2Xo4JDalt8UgZN5UiEEqCdxbLQgcPnKivM595Fl7hkkQGlcSaj1kV5Pzh1UwmFyQy/bQra/u4lXi8gdHQpCuwJpPLrRxvhX2hby5drGIJfDmPW+swJrrPcnnkf0F0YyuicPXOIncr1DfIgjKQLapOeU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(56012099006)(261026121527099003)(261021135927099003)(261021121427099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?+robtFghuWg6txVd7fvZSbql65Ogvl5tRnjeUXilVwSaonxC4p1zjEBd5L6/?=
 =?us-ascii?Q?SU5+8QiQVRW2ExxL9HNLkbBzEFQWpgPMr0bsJe0UjY/i9MN+rd8JgZaXZ1ot?=
 =?us-ascii?Q?P5gYsWY3fbaemniNn4vtU6YBiuMYm4ZVaeEC4Fz6GHQwHABQlJsyN+opn9zF?=
 =?us-ascii?Q?Y5OPPcGAl7wAYi9HMXYHxh4aB44BDSMUq5cQHBNYo+S+F+lVXKLzFnMSq7tP?=
 =?us-ascii?Q?XXyg7I7jo6b1O+RLTKAcNhnrWw6pr6gWMmBh9v+xO8cFN8qmLknTc7xvemDr?=
 =?us-ascii?Q?OhcRbLiERxDzkwZrbzXJivLSx1qMyT+P4S4tQgnd6hPxdj003olz3Z2tauv+?=
 =?us-ascii?Q?u7zaoKuPYt9RehwpHg9Qv46XhsYNU2gYA2e89LpXtEKskyt7V5gjXTRQGnuo?=
 =?us-ascii?Q?bf3vy8y2mTjt1Wf1QoQv1p3Elnx0rF+PD8cOHjhOpJgrRVPr/duoEPjAbKns?=
 =?us-ascii?Q?gjDvTPBGHA8SkQkadWa255SAOIIQ3XZt5qbTygmH7FS5HO6ieRBJW4QSPraj?=
 =?us-ascii?Q?15GGuit7q/DC52Y76ZdPugW6RRM2kXl3FRtyXljPGekVP/afsEQHWLFVdiw7?=
 =?us-ascii?Q?vta9bZFkKZmbJCwYVvxX4khKqU9U51LGkUcMycsJQqD43Xn34UGK8cf7DO0h?=
 =?us-ascii?Q?NYG7Hn8DZG+SDyFhY5FcMD/pmJNbVS6RbYUUC62tbEgvZ5PZcTL7jU9Bjw6f?=
 =?us-ascii?Q?THd2tDwLf3SHaFb0WN48oTXxyjtXqX44C5inm/kGWUIJXmgS81eouwlw+gRn?=
 =?us-ascii?Q?cyKsrouRWU871seYsG+VHJU2xJDNevKHGFsFhhL+5G6lBRDtGH4jr7+Sug+D?=
 =?us-ascii?Q?TxnQ20oiADKrMHCvXzmBntICMVSRivaNY1yKQG2S7wY4hS989VjuqWjdN6BB?=
 =?us-ascii?Q?Jlb9bawUg7ukVNCrM0sWPWCGCLXJMhe56NzQZlz8gqupMmFG3VwnANshWgjt?=
 =?us-ascii?Q?99hXXklJ89B+fBnQF8t9Zv4KgHkyzOAN4R/6Am1ktMU15d1Psf/7NJja+peu?=
 =?us-ascii?Q?zxBv7vYoAuUy8f+12vZE63JbD7StKraLHHQBS/8J71bVHXYYRKj1E+xwccvY?=
 =?us-ascii?Q?rn+XtNYDtaBw6BoR6YQ3/WLigjjmxXq2MRGccjMzork+oSMuUxlmpnc2v0Ih?=
 =?us-ascii?Q?Q7Zywc5IsI4UAoWo3u+aSrMU2cKRZ3rSv808hRGMtHMm2hqRFjxpJePvxi55?=
 =?us-ascii?Q?m88jnGEXwfa4nBKGpvCKqZpgV+OiQE4MbhqovaWSBDZW5G2KWP2bF/h91Ofm?=
 =?us-ascii?Q?OksnvXoT/OkH5a27HjJhmnnVjmMHzNow2NBEM3OGSiAk7UkZxATVaAIiARfx?=
 =?us-ascii?Q?lyq1dkFt9BfMJ9nO+rTqEL2vAGj1UD5r00PBgjY4uYg/ujotub9kVv4/tTPD?=
 =?us-ascii?Q?z/Hl2AvlOGfv/dsQ76oSP9uxBpdnJ8Qmw87iTeBZSFBpCwgVe1k1yczmZcqr?=
 =?us-ascii?Q?ajlkvPhzjaZOoBgRLfoF20BwEFUeGaDVy8FE7h/DdML0Ys8jGfszYo6I9/uE?=
 =?us-ascii?Q?f14zO7Z0ECQx6BeiTFJQniKOK234BX92hE6fLV9Fy4yB4d0iZ4BXIoKHWdks?=
 =?us-ascii?Q?JtmqzHbiIuOtl9H51pkvPEevNtMsNz25Z4gtsPpo6JayayayTqdYBYug1Iku?=
 =?us-ascii?Q?A/VnpJYrGDyGiTZtZL0/UnD3h/OJit9o1gBwFHcHoshi0MBFN14MmD/2Dbwn?=
 =?us-ascii?Q?8DQ5771GyhELsV2ewwnSFhulSQ4dEgcDwR0J0v2/dqVMJ/gU?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f81079c-e8e6-4c88-e981-08df5623dd09
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:40:14.3022
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tpDWJbeekO67PvTpdy19/Fw/KyPfsBk5KbvcVQUEI2NaYSJmkmV6J8bin+6qvhTo
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR12MB9081

On Fri, Dec 04, 2026 at 11:31:22AM +0100, Dezhen Lu wrote:
> Hello,
> 
> Two cases where rdma_topo ends in a Python traceback.
> 
> Patch 1: if no NIC function shares a CX DMA function's V3 UUID, topology,
> check, setpci-acs and write-grub-acs fail with IndexError instead of the
> existing "does not have a matching NIC function" error.
> 
> Patch 2: if the VPD of any PCI device cannot be read (ENODEV, ETIMEDOUT),
> every sub-command that reads sysfs exits with an OSError, even when the
> device has nothing to do with the GPU/NIC topology. Before e97c7dcab37f
> VPD was only read for ConnectX functions.

Please open a PR on github and ask Vlad to review it

Thanks,
Jason
