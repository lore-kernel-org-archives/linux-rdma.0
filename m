Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836575;
	b=rt0/mMAI91OLXgCVAGKve0BhP4zdtTwnlXIS8TdXxSsyjqME0hv+xEt7iVTmMeoxLjZW
	 p80Bv1bRc8uZB7aIPRzpP5wYfFoycqKmn54KHhLvWz2ufiMPoNEhvW4c6FBO4uOJmBLSi
	 bZYk5oDiKR7AjDNsAv2sld/WaUzWZ/a7pv3XjgBOgAjkSNCKw/zJ7XCqT1WCzw8EJSE83
	 7aU6GJhGCTbuGF48UdwdgThOL2PL1TzfRFH2qc+1l3c0QXITFKTWJZPcVgflpulorCZTW
	 H5+o04ODc+5fqG3ZcLPHZ6X7j9ph7YsR54W9gYkJPZ8oYM51uSejzP/CUfc3SIxNdRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836575;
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
	bh=SHV2m/jswiKCtOoaSDC1bEYf0nIxd9MStrLrp4slEtE=;
	b=G5z4d03yiu+VxzuCKH6V2R/+lZqAsp8wKz1McMoOKzQW8xMN/N/OM8XZr1rDlXdMlRWL
	 zEC5JhTJ4AwPUYeSe50sHv8XyK8IjkExqk2ayUl3RR9IGzl4zq8wEowWzOuCEhCDr6zCn
	 tpltQpk0DDwfzmHLFfQDsS3F7ORZQRKkdVfOATBzJGjkcnvXQLq1d0fcskf8ZHB18T1dp
	 0o1DHxXbdmJozqFbICH23JfJQp5edJAIr/vAgl6VlZk7cA/clGxKkuZI1MTSUTEeqOIlx
	 r+3muunOWizGW+NPzwk1dz64YjQZetGb8/uqCY/TUTvJ9lXpLKkA9T5tCi0ChR1pX7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y8iC7N82;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.13
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011013.outbound.protection.outlook.com [40.93.194.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA14A606A33B
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 17:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA14A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Y8iC7N82
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ds1sIu1le8D12UqRN6J4EcJ5kqSNHLePVL5tcViHQ/np8QMchlOpLPOLPiWss6GWIKjywVDTGO6x8LfO4IRc4MNDbB33GAEiPB4FH+/ICt4tIvP0O1iVwsZ9WVG/Eb9BU9t/6kvJSu5P/Yn7mT8dBNKS7OunFtPRqzyHfHrIPjpLhl3/loM90EZXarpkRmZp17EToXoi3HOOaBMckKFQR9rfPhMtRcUW59eq9+LJv5L9G8EziCPCw/23Kr+LlL3Q2sGKv/+HXOtuQY7Cpj3vEDNlNei2J+qNk1ruW5GXeRCn2byHctYdMG3LxxhhjMGIhSRpQyW3A1XPA8pAkleUsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SHV2m/jswiKCtOoaSDC1bEYf0nIxd9MStrLrp4slEtE=;
 b=Ir9v0H+sXA0VN6gcWJE/VOlYfyFchu3LjGE+m8P0flbKt+dYPJudgiBsWvlENR/cjvhqBkb2uuEQGHFXEWfdp+ie1/VdpWpFH0ERHQ5HB7TPiojlkyfkKObXz+QbqVttJ6mV6bIAy2MfccaKVMEq1XV/NmIphaxsIlCUyntFHzZbxO8r1aPRjBvbaANVauRd3Rk4rdA3BE9Lj5jI9vd71z2D1MgYdOY87DfEiac9Oim47IgRhOco0tWbSa11SZ88rUl2PyLQfHlroCCM/q87tfDur6RkTbSWoedfzzGsbirRPz1cYIh+zgQztUfK2g3Zm9urlqMuWolxK0YghMydhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SHV2m/jswiKCtOoaSDC1bEYf0nIxd9MStrLrp4slEtE=;
 b=Y8iC7N82YeVoGnJgBwYdf9k4zw1aWkOCmRBS7PuVKHtA3s1Ek5UUt9hYr3xdtr1BlUpBXI7YQQcSQ2ivLdY41VQ/BHHmWFZC0LAHt16C1gQunYJrIZhgZrrN8vOVpFzIlEqoxgv6ktZCtmRUihY2AEKxuf85qQrIMJV7xMd8jZBAmxAGWY5VnkRjrfySrB5kZkc5tNtAVn3t4TE7hzR80YVugMF+fb0uFCa9nPi8khslNNwWDlEq7sG3Y+SSO6pCvOZUggI+OtZwPyXb+1RRH6qd37pPt1hBfTTHRIyTHQEEDa2X1ASlX/n4rjcmWe8WHLgNU7zRaVF5ggrdaD4g7A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by DS0PR12MB6629.namprd12.prod.outlook.com
 (2603:10b6:8:d3::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 17:16:08 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 17:16:08 +0000
Date: Wed, 9 Dec 2026 13:16:06 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Tom Sela <tomsela@amazon.com>
Cc: leon@kernel.org, linux-rdma@vger.kernel.org,
	Michael Margolin <mrgolin@amazon.com>,
	Yonatan Nachum <ynachum@amazon.com>
Subject: Re: [PATCH for-next] RDMA/efa: Report 300Gbps link speed
Message-ID: <20261209171606.GA1798502@nvidia.com>
References: <20261207133616.12416-1-tomsela@amazon.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207133616.12416-1-tomsela@amazon.com>
X-ClientProxiedBy: YT4PR01CA0444.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:10d::26) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|DS0PR12MB6629:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c8acacb-0815-4088-bf40-08df56181d37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cEI+GaaP/tcdXuo8CmTfl0ZWO1MetKxFommuC8EDymVL1p8qPeFU6TSdsfthaEwQaX0vkb0+mNsl8tfI5ktoiHFgWUKywl7ydrjw5Z/eKqcMw4iaNNpxv1ncJ9B2cEejPtdMAS9eghkNVRcTCG82EyB951wzOX3fbbeeiE/cJSRggi5MmA1w0u6IrddJpBTAWgkFn7fzZ0MkJeUOw8fO1R4b0BBeh6uzDDbDWgoUUc8gjATZgq9V8N3g5G5hrVsg57TxnKnIYgTny3wDO9cfBuYF4L2FhyRxM0tiv/P++p12TAROM0FlAWEdrUfilM6bKzGccQkzgifQYu1rwq4rPZkjXXfkyzbJI19XvmGagOx8EJMPo95YucrnlBRHBZjPZ1y0vkUlByoGXz/I+5ArFVECXRMNxJ5/aZ+Z7i2uCVUTz0s1r6Wz/7ZSykOKFA4q40Q/g3ow8WljnbXNVZLtjlj4W5OSoZnpa6/JNxGYmNB/JEPa6Ip+bStCKTuWv7OFbvD181/u4obnc2My/HB4AGKuBYgXbDSCiitzNcML4fUjnxTQ+rB3V3EH2XN6YteS2e4wPpVCGs+EHVHpoxWED9400iMVNrhb4pd2KW5eaczHBwV50TIYe5ldBSZAptBQGoZODdEFDWoagqUhHfoQqb/hNVFC0iDkloYtvbqbX0g=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LdvF/pp/f3SwMvFuraoVzLKKMok88qXnAiR5b4JOuAPVhpdkGGFTIjysJPie?=
 =?us-ascii?Q?TVFunavTIFznNqjaXBfltLxfSmsJFqjegDK2Z/rCPmVmzJJU8oAXaAG7UzGk?=
 =?us-ascii?Q?U9WU+Lbfjs0PurHc0tUbdZDB+xOggD1nW78gQDblGKesfqVaE+OEeD3sw4IB?=
 =?us-ascii?Q?Xyal1p6dFIE9BoxUWjTWa2r4rzQqGPR3wL92naDUl/+WNDkxzbggHuIa0gEr?=
 =?us-ascii?Q?odMIcvXqGl2UVDg0Y7wBEo1yL9zcpKFyTvri42LxJ3GmvHGUxW9ISdGbCSBv?=
 =?us-ascii?Q?hBcKf79SnfiyOiGHJH8ArjLCGgozjV8C5CnysErjWgLDnemdCIZLYZqJvLJz?=
 =?us-ascii?Q?gytWqz5oMEbIeeg6lTHzHStJVmHxDsLIR0JyVzgYGu/DYKuj/rx/qQFt9ZKc?=
 =?us-ascii?Q?BefiLfNyqsXDNdPzv66b53R9wWynIDwSaOY2ERfnvUJ2KEvX3vALbIAxwUgJ?=
 =?us-ascii?Q?GwLRKFsdaY+1WDARuMldwx6tvs7ySAa5jinAgclploOwW1NtqRIY+LhC+T5W?=
 =?us-ascii?Q?/1PX5SmDBamb1FYVHA+2H1LJupOZGdu8gYaLt+1amP9M3JEX07oDlzM0EXi7?=
 =?us-ascii?Q?8vp+qjTOnCxTgpe74+nqtxXaDrbPgljJ6XKMFJNAkNkmyD9Td134jCazBeav?=
 =?us-ascii?Q?9cj3yiHZa9ac9EH/BcwufdYhkODMH4aTFfHo79IiVZvKQQI85yEDGH/Wp+Bc?=
 =?us-ascii?Q?z24hwN4IFws5RhkE5W3dAwUOPrDfxHLlhFhmDYpcG4iTJjprlGagjsaWkYes?=
 =?us-ascii?Q?9lGcjrV9Yr14Bxh3D+lrEMNe32f1AVDK9r9BmsWkO4o+LWcK+IWW9vxYft5o?=
 =?us-ascii?Q?RIDerOySTzS6oqRdWdHV79B7oNQpihnBtmbJIWXiBXI4Q6UtpKWKOcfyKYd+?=
 =?us-ascii?Q?EammK3hcf/EPywbggY5Bz/5y4ATrrIhIxRXalZqwrcJ6ltXahFN4P+n3umMR?=
 =?us-ascii?Q?G438VsyG3d0Qcw8mnGXlpp3Zm6S4MU38hf22iW3uyJ3WOJa3EKifzZa9aFN1?=
 =?us-ascii?Q?kkb5Z2Q9o/SIxBbRaioX6cd7Arr1cvYw3cWlrZFdkyP9DspHlbgCXIlAu/rQ?=
 =?us-ascii?Q?8t7ga5KK+NcyZkE2FiXRGWtbEYJ3pWgTCbZIMy5Co5qcopm2sikJKYlwxOOT?=
 =?us-ascii?Q?xBY6RRFm4RM2Je9Y19xyQUt/ajrWoTuJs4hpdKWiy2J4BhY1WH3qONC5be7k?=
 =?us-ascii?Q?c2tregXSXee+RsoiK9Z2sS72JhKMt/78iBuh8ZPq068g90UYGLwVemmi3aQW?=
 =?us-ascii?Q?4MvXa95rNhc1WO+hSvAZzGSWr4pPMgfYS/+bebzyC7BvPluENl6YbtfECGtm?=
 =?us-ascii?Q?SGskYuJmf83Ps7s6XwEscFH2lgELfTWZYX4fT038gsO+X6694coqzLAt7nSI?=
 =?us-ascii?Q?+A3wERYZejPl6OvgT3WmL7lJ9fIN0aC4xeJm+YeeG6xTnRQ9XDEa80ivybt0?=
 =?us-ascii?Q?RneXyRGCELI7Rmyc74b0GGrex7bQdtwiqrU3p4RPXihRRxqCXRNymkAttxZ9?=
 =?us-ascii?Q?FdQaUI2NABy+hEcYJ2m7l1iAJWm6EJscdLgc2vNoLvEvOkEAjgxkpz58uvhO?=
 =?us-ascii?Q?6Ze9z2MMywbKdhJA4IMN90NghGpx/IcOYWu/nF2D4orvphOCIeGU5dULGlln?=
 =?us-ascii?Q?2zAPGXVOaT4WEg/5kjf1HJfjXqeGPUFMZ67MBqKDlE0bv/Z6Dn4lKsJpDROm?=
 =?us-ascii?Q?ybHFZmGTVS0VJG+Std00ry9K7inPFQJ9LoAMDmQH0iJsS8ah?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c8acacb-0815-4088-bf40-08df56181d37
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 17:16:08.0467
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6UN0p67+SUUHnxQ21krcPaGIDetAFr3UQIOBQR8TIHvMosmx70bI1uj/6vbZjSjz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB6629

On Mon, Dec 07, 2026 at 01:36:16PM +0000, Tom Sela wrote:
> Add a 12X EDR (12x25Gbps) mapping for 300Gbps links
> 
> Reviewed-by: Michael Margolin <mrgolin@amazon.com>
> Reviewed-by: Yonatan Nachum <ynachum@amazon.com>
> Signed-off-by: Tom Sela <tomsela@amazon.com>
> ---
>  drivers/infiniband/hw/efa/efa_verbs.c | 3 +++
>  1 file changed, 3 insertions(+)

Applied to for-next, thanks

Jason
