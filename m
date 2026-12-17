Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.102
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797517588;
	b=s43u6kayTeitnEBR30TVSVqiiDlSO64vmrsRZSlegbqqhmoTLl/AU1RCyfuzPKJRDtbJ
	 sNkqD27QY7vXdc/4TdrT6tRmeFKPeFAW7O5S8NKSfGg5Ai4+0JP2ru95MZZDUseIjHVnQ
	 kS/JyNT+VDoAA8WHyyqiYhLRM7qXn7dE8Yqk33biN0NxR954SOeeQR/lTddwaFMHOMSdb
	 aRd0rKuSOTQT0wUtLMn/vqhOMmewxIFqEa28CobhNyXt/xsCdA36cECHqu13W8SU88rBk
	 jWur7eFiIQkWTL5AGaXV15Ul6febVzJ/VnpW1npV/VnU3e4Bg7QdVELvUmk0iKFgypQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517588;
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
	bh=pb/y4SOw5A2F6albF/c07budVrYrZhP8i9b8xGyp6DY=;
	b=ImYZKMBmY/9TYEi6JUewRDnNUO/vX0QdCaEVdvFntq4z8QX00ZFW+EpqkoxD6xQ08Xbl
	 BlE41+5/5FL9mxWCkj3Ub+LHz8Kwv2uKxBTkFJf+icgWk5cwqLdvJhMGB2h2JbISnfnCd
	 utmgRsB03R6rAOCt/gMwXJnT3XGnLw7pJztKW7SgUDNQUJrg4xEarna1CAwJdl7peDmpf
	 njCNati3sXvAnflt7nhOM/2Ah6xqx5kTSi/YmU52x3J2/vScsH3b7Gm42gHFA99wkdNoT
	 kekercbg7PE/ukfRbYrQsmxhHrIyBxaNRH6EZx/QeT7ZWzm63J7kTsdlmb9Au15wCyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ddn.com;
	spf=pass smtp.mailfrom=ddn.com;
	dkim=pass header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=p41NqmJv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.222.82.102
Received: from outbound-ip168b.ess.barracuda.com (outbound-ip168b.ess.barracuda.com [209.222.82.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BD2606A31D;
	Thu, 17 Dec 2026 14:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BD2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ddn.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ddn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ddn.com header.i=@ddn.com header.a=rsa-sha256 header.s=selector2 header.b=p41NqmJv
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11021115.outbound.protection.outlook.com [40.107.208.115]) by mx-outbound-ea40-199.us-east-2c.ess.aws.cudaops.com (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NO); Thu, 17 Dec 2026 14:25:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IOBA76kwRSSCrxB2WDVhgyFVQKyExA0X44hpxcy17nIEx4oAlCoImXosKxRgHOnRtpj/d1kkcSz2iq+b/AnYf3TRPMxOHJBWwfhHqd5d97WGb/Z2++X5Y4lrnFfck8DETVxL6o0ugAVbDSOtMAxpK6uhUceQAOmOoN/Dt2jy2GRr1DclZN8O+W1xA0JXmj839nuKNNstl0O4H0ryZGik7BJTPD8mAPXYEd1o3plzUzzadIDJu6QCna2MMWHXmO0Ywf8SSGDXDX2O8A46Kna4QRIMW/p6cI7fhx4zFf1000OLuRtuMB3PVBfXek8pbZYh37/qfXPanPVFpjYNBbNz7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pb/y4SOw5A2F6albF/c07budVrYrZhP8i9b8xGyp6DY=;
 b=bvN+cRVlMfcU65msmkLByHDP/VoN0QPhsptIQr8xzPl/E6ok6Nf7tSOk8pAllniFjL/NdHO91CZnei6O7qdGBAvPgAe2hJcmey470uzFwfF3vHHxgIaqb6IoOMNrRixWSdan0x/ArAG4s8LvgwfBDPDHX8A5Lreeej0q8ZA3YfEZ9DcV9+9+UnUuwum6saK1q48vyHdubqKRdNmlRhx867OAAxHFS21yiIGjhadKQA9KmllRGUWx07UW/Kc3Tngaal+elzb0korzid9NRu6/N9WtbSO0flqsPzX2C551oQNnFrOqYzG2GrngbEuVIjVcmJwYxYqZ8ryvoeNVBfT+sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=ddn.com; dmarc=pass action=none header.from=ddn.com; dkim=pass
 header.d=ddn.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ddn.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pb/y4SOw5A2F6albF/c07budVrYrZhP8i9b8xGyp6DY=;
 b=p41NqmJvHXohHp/hLT/q7XuiAc336IiFDUmYaRwgvp+gwyZYbj3HQJirz5uwFKVA9+8mq024sU9dx7+uaW1urSTJvYGCN0nHnRZ11xluDIXN1jc507BTCWmKLdFrScWdfkiq/tK6Ar5ucDOS56WRr+A3h5n5aZiFQoY7o5izFmk=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=ddn.com;
Received: from SA1PR19MB5570.namprd19.prod.outlook.com (2603:10b6:806:236::11)
 by CH3PR19MB7907.namprd19.prod.outlook.com (2603:10b6:610:154::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Thu, 17 Dec
 2026 14:25:55 +0000
Received: from SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0]) by SA1PR19MB5570.namprd19.prod.outlook.com
 ([fe80::6167:d6e1:2c7b:a9d0%5]) with mapi id 15.21.0709.005; Thu, 17 Dec 2026
 14:25:53 +0000
Date: Thu, 17 Dec 2026 15:25:38 +0100
From: Etienne AUJAMES <eaujames@ddn.com>
To: netdev-bot+sashiko@kernel.org
Cc: tariqt@nvidia.com, saeedm@nvidia.com, leon@kernel.org,
	dtatulea@nvidia.com, mbloch@nvidia.com, netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org, feliu@nvidia.com, davem@davemloft.net,
	guillaume.courrier@cea.fr, jean-francois.lassignardie@bull.com
Subject: Re: [PATCH net RESEND 2/3] net/mlx5e: IPoIB, compare real rx queues
 when creating a PKEY child
Message-ID: <ayPw4pIqxNvGBYoY@eaujamesFR0130>
References: <50727c88c992dd1879d2e421b6084977915d44eb.1797345886.git.eaujames@ddn.com>
 <179743595677.3136.5567375763989414108@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179743595677.3136.5567375763989414108@kernel.org>
X-ClientProxiedBy: PA7P264CA0328.FRAP264.PROD.OUTLOOK.COM
 (2603:10a6:102:39a::21) To SA1PR19MB5570.namprd19.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA1PR19MB5570:EE_|CH3PR19MB7907:EE_
X-MS-Office365-Filtering-Correlation-Id: d0e5490b-fc4c-4414-486e-08df5c49a80f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|10070799003|376014|23010399003|1800799024|366016|19092799006|7416014|4143699003|11063799006|56012099006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|261022075727099003|261021135927099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	En4XnAt2Y0oiQyD+4kINSVvRmftKaMSdrTb5wL5AKz8LGUlt8HjOnojop+Wtm4L+sJUadX/mm4oc1O1H3ktt9JUtXcOvyduHTa4VKdNweW3yT4Nusod9d3u2DloTXVAUsqjzCfmQyWE9EgxBwlJyVMN9afRiO5dg4dZtFpjUEuCYUA6dF1tOCezEMnqPa5nonQafJZUW1qw1Dm6pfCEFu8ULOSSHbEde5uvLxe2oHwVAr+RLspBqpsj7yZAOQq3fUKUspbnLy9eFjG/tgkCrNjwJlwvbOQP8hITOsV9Wg7DlcYQA6ntV0MLMjGzgjupAgzhILY613Yi4k59RDWLtxkUxrUJgp7Gxdo72RApoh1MfhujclrrA3Y1h/fwmeKRizRDGVUdIiySZi0mvT01HMYKtPqUTJX2Qgd5PvjtUY+LFLbWe4Q40lsCBa330X6S8MTRVTh6oAQkphfAAA/VCx/A22HiVtsE9893W4E170cSDq9gUaQf3GnspH5wz+hZypekHoLnGFRi2LfzhM9EPMECzJQJ5xsQwEsH2AuTPtcYp+0M86LZMgtDoN6CQG0BGyx3qD3FWYJG4YbKl012cyoTePvz6XH35w9e5qBVmpwYze4r968UqWjqgIgozQytMU8t86oCKNGzbOfrKOhxUpSBefvJc+Q0H0bkh5Qu9t/E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR19MB5570.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(376014)(23010399003)(1800799024)(366016)(19092799006)(7416014)(4143699003)(11063799006)(56012099006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(261022075727099003)(261021135927099003)(261021121427099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RHl4RW9xSC9JU2huMFNCSi9JYzVUVkloVHJOT29Sd3pvNlhRK09JdnpyQ1JE?=
 =?utf-8?B?L2xZRjBjYXlFL21seGQxSW00Q1hQYlMrM1M3bktCRFBETWticGxJZW1tR3cz?=
 =?utf-8?B?cXBCWXRHNlFNT3pUempNekllWE1HSlJBZXJlcDREMWlhMWdZUjJ3NkJaQisy?=
 =?utf-8?B?NkVrMXlOWFZrWHU2T0NSY0EwV2x6aXl3bEFvbVp4VGNTUDFuMkZnMjlvQ1ZD?=
 =?utf-8?B?NVdWcFV5Uy9UR1ZNZTlJMUtTcWhNNXFwSncxVVJhdGJON2ZyWU5POUhseXZI?=
 =?utf-8?B?Y05rTDhsRFFCUUhkcnhheWU4M3VCUkk4OVJTWlRzTnpDZTVpQXoxeFd6enBH?=
 =?utf-8?B?SlVPOUlyM0I1cnZUa2FqNjV3blhRTlQyMnZqN0JFdjJ4S3JId3NHWitVSCsy?=
 =?utf-8?B?SDVqWjYwTFpsWVhJMkxlNXpBQ2tSQmRMYUNtL3dJQTVZcUoraGJ6SlBFTDIy?=
 =?utf-8?B?ejhiUEhqNUpKK3dQVmxQaXBRdzhLTGpuYm9TRHByc0lCL1hWY2RFNXBZT2Jm?=
 =?utf-8?B?aklremhiVlA3MTRtK25yZTZXdW00YXNGbjZiYWtkTFdpbkV0aDJJRnBiMVA2?=
 =?utf-8?B?NUhpZTBhMWU5ZFFmT3k0dFpXVG5YenBzNDlwcFdLYjhzWDcvS0R2eXhXS0p4?=
 =?utf-8?B?NkxUMy9yWldibldTL1NjK0RtcGc4Ymd0eWFpMG5wK0l3dWE2aUpVNFFXcUlW?=
 =?utf-8?B?cnAvd1RFRW44OXpzNWJxby9tcHArbFI3Vjl3dlc0N3JGZnUxeng0SWwrYkhr?=
 =?utf-8?B?T0MwY01WQXYvL1lxRGk3VG5oNVB2cThBbnUxZS9mR2VWRGp2Y1Q2RmZWNmVu?=
 =?utf-8?B?UDRRbi8xK0ZoSTBtS1p2NEtLMmUybHo3ZUIweTltdEwzWE56UFFGeVRmZ0x1?=
 =?utf-8?B?Tk5Sc1ExZDRrQVNTTDVycHNCZ1VoN0l4c2plR2RSY3pHL25nSjZ3M3o3RU1L?=
 =?utf-8?B?cEdLN3NHYURNTndyNUNrWVczeVZITU5WbU9kRFN3Rmhza2RYdG93R2tyWm50?=
 =?utf-8?B?Yi9EUENEbHZaQ0Q0c21XaUVGUXVsV1V0MXJiU1VaTGdvbnF2a1NreFRjVkRZ?=
 =?utf-8?B?cURmUW1TS2hTR2h5ZkxmdkQ2ZEk2WkxsYU9IUTBMNk9VMXpCMER5SStlemNB?=
 =?utf-8?B?YThSb2EraU9tclhETkpTL1lEc0kwOVozbVJHN2FNeVV1VnNCS2lqYjRhVDB2?=
 =?utf-8?B?Z3M0dFl6Tzk2MVc4RGJNdEh1SGp2VkZKLzMvSkV1K3JmV3FJM2l3ZTRJT3Ev?=
 =?utf-8?B?a2RpUVFPSUpTa3FMSk5TRzAxUzZUNUxnZmR6SDBBSUE2dExtQlUxV2M2MHRD?=
 =?utf-8?B?amFSRXdTOGVtd3dscjA1WEZleUJuTktQTE5zanRkd0VtNnQ5dG5mKyttVmdy?=
 =?utf-8?B?L29GZmpuaVB2T1haSURQRTd5RnZVYzEycHR2eExtV2VYdUlOdWdseUs5ejNk?=
 =?utf-8?B?dmd4Qm1sWTlLUWxZbndvcUZuN28rY2prMkJ6VmlHNGUraG54QnNkZldRTlhy?=
 =?utf-8?B?SjFFSTRzZVNwWi85Q2JWZ3dVeUZLdWdldC9RQnc3U3MxZTdZT29VeWN0UWJh?=
 =?utf-8?B?R1NmZ001dVZKdVhYUmdXaVAvWjMyMUVtWFZOUTdYYlM4ZDZDUTJQRHM4T0NN?=
 =?utf-8?B?Q05xcVM5YnhCbUpyc1AyWUJFZkxnRk9UOWZWV0phem9KY082SGJpb3c5dCtN?=
 =?utf-8?B?dUUzQ1U1Rkt0Mk9naUVodFJGQTlzVFFUTUtNMTJNWjdXWEpEQVhHcGJnYksy?=
 =?utf-8?B?cVJzbkthaFJvSXcrZlZaS2pSRWY0dmVubnIwUDgxUVFMU1RhUHJGVytJU3R2?=
 =?utf-8?B?Wm9vU0xYbmJha3EvVGFCbkttb09PNEpYWXMvZkVlSFYxbDdTam0xQ3hDaldu?=
 =?utf-8?B?c1U2ZWhCTnpiRlJHN3k4OFdPTzlRVWpUc2loU3FWSFc3UjVLSnBSSkRURFhE?=
 =?utf-8?B?WjdMZ0daTC9GektId3dQbisvZFNkdytoYmVnTXpsQ0tLNWZHWHk0UVdFOXlv?=
 =?utf-8?B?cFkwM05IZmhpSStiMXNYcFJjalFLYjJJYStYQkowVmNSb0lPQk5CeG92TXpN?=
 =?utf-8?B?OUtHZWhNRkRydXdhOVZEN0FTaDFTTjJjeXVzNkxlOHNyS3gxdTJ6ZXlxeGdV?=
 =?utf-8?B?bzJHNjlzaGJUaHpZMjQ0bDRWd0JPZGU0ckVxQWlFTEt1SDJkV3RZV3IyMDZC?=
 =?utf-8?B?WnRNVHdkUkVyemVHRGI4dk9LZjV5M0JZN3lmSCt0bTdmbW1jVXNTS2ZRekZ6?=
 =?utf-8?B?bGlUdytwV244NzFhdEV0MU9VbFhydG41aVJ4WTFZakR4OFVqclhTTHVlcDlT?=
 =?utf-8?B?NzVxWmc4UlREcEhLVjA4bVFLVlg1eiswcHFINFhqYWhaU1I0MkxRNzg0Ykk5?=
 =?utf-8?Q?ewEkuBvRxlmsv25BiE8Tq0mrfofmHQQgzuNCdStoDRKCo?=
X-MS-Exchange-AntiSpam-MessageData-1: fyVCfqKpg4WjcA==
X-Exchange-RoutingPolicyChecked:
	ZTVCNUASXfdgZPs6s7Od9I+EEQrj+WbAtrQ9BLZ25DWhzqH6uwaBQjdHn9drCV5tpI3ZcrUSkCSwIC1Yy2K6FgWTEOgN6eKhuWLsSQh2VBydHkaxe4jf9jOT+UJSWBgTBU2MgvsY28n9cqxxt9A8T/9np2W521INZm9oLJL4EySBSMWjJNKT5LUNNBA4RLs4H6k+g5T2paGlUtlvi+ONEabwDYmbxu4SVkoehDYp4MHF1b2GsiUANVG7n1iTgZoPcmKq+l4srnY6OOzv/U+w6aFR0GHRXJZjmMvaPhv3RlEPjhs86TgWOcIiTrIEldNVSDhbModgtfUoXoe3ldm8vQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	Ja10ZLZdK6mmvoHllwGWp/VGiRqNhCeD+ICiTxqoHNr1zcZfDixga2pMJ3Qg200VJa/YKWr3mBXbY3M1c3OQiw854RbTrcgrtKrGmGumfMpVAp5OPXSvYeXB2ZkWsu5WxUu2dZ53E+kYocRQubRHSU6aV2DgkahkdUHlJ0la4YfXEgTmLOOsTMX1wk/FwRuC6RxXrzXIoNDumhfpVVfukQvzz99RkwnNmk/Dyfqegj7SpiJlmHUbZTEaNwJW8kQeIesCYSJOi9bnY2fPARZsq0NbJu7kL81KAtLJXguFM6Z5syua89kezmDtIJH+4UdK3+kg6wwcntJ/cfVhXCkjMT5dChzlGjSySBJBCkLC4WSXqSXUGMjP+0htunMX6517bkRIqKrFLMoZfRV37eNZHkwD2plUEkqkUb00WwE+0ZZRnfEfRh0gQ3CGEFcNOM7il8uY64T1yzlrqEvSum4x647F5uzEuCPVwQdJ6hhziVXTUx8xeEOTN6ANRIlGgZSqeN/bJ71su2N/SVx2FSoZkcIwDIIkplufX/zucBCj0hhoBmA20QrbLmamb5ldN84Jg/eq5Cc+TtwW+CpwMbTvyFCC6V7JqTXvIG7LaHC9bS8PX5ULgW0WoIlnnhKL+qVPYdpEQrBJlxGz8Ng+K/Rt1Q==
X-OriginatorOrg: ddn.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0e5490b-fc4c-4414-486e-08df5c49a80f
X-MS-Exchange-CrossTenant-AuthSource: SA1PR19MB5570.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:25:53.4546
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 753b6e26-6fd3-43e6-8248-3f1735d59bb4
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sJppIVLk/5diH+LfFXbJymQhi7MC4dp632k6Sq5TqfqzZF/3Ocx49x+tz1ndebtOWWtqxk1sH/mC1Ofci/isyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR19MB7907
X-BESS-ID: 1797517559-110439-13381-16765-1
X-BESS-VER: 2019.3_20261216.2307
X-BESS-Apparent-Source-IP: 40.107.208.115
X-BESS-Parts: H4sIAAAAAAACA4uuVkqtKFGyUioBkjpK+cVKVhbmppZAVgZQ0Cw5xcAi1SzVzD
	TRMtkk1dzcwDLNyNTIMi3NwizNLM1cqTYWANgt3IpBAAAA
X-BESS-Outbound-Spam-Score: 0.00
X-BESS-Outbound-Spam-Report: Code version 3.2, rules version 3.2.2.278363 [from 
	cloudscan16-106.us-east-2b.ess.aws.cudaops.com]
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
> Critical: 0 · High: 1 · Medium: 0 · Low: 1
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] net/mlx5e: default netlink IPoIB PKEY child creation fails with
>   -EINVAL
> - [Low] The code change in mlx5i_pkey_dev_init() (ipoib_vlan.c) is
>   correct: it now compares dev->real_num_rx_queues with…
> 
> --
> 
> net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child
> 
> This commit changes the check in mlx5i_pkey_dev_init(). The child's
> real_num_rx_queues is now compared against the parent's real_num_rx_queues,
> in place of the child's num_rx_queues. The goal is to reject PKEY children
> that open fewer channels than the parent has rx queues.
> 
> > mlx5i_pkey_dev_init() checks this against the child's num_rx_queues,
> > which is only the number of queues allocated for the netdev. The
> > channels the child opens are capped by max_nch, and mlx5e_calc_max_nch()
> > also bounds max_nch by the TX queue count, so the child can open fewer
> > channels than num_rx_queues. The check then passes, and the parent's
> > rq->ix overflows the child's channel_stats[].
> 
> [Severity: Low]
> 
> The code change looks right. Does the commit message describe the trigger
> and the failure accurately, though?
> 
> The TX queue bound in mlx5e_calc_max_nch() gives the same result for the
> parent and the child. Both netdevs get their queue geometry from
> mlx5_rdma_rn_get_params(). Both profiles use max_tc = MLX5I_MAX_NUM_TC, and
> neither one sets max_nch_limit. So both end up with the same max_nch:
> 
> drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_calc_max_nch() {
>     ...
>         tmp = netdev->num_tx_queues;
>         if (mlx5_qos_is_supported(mdev))
>                 tmp -= mlx5e_qos_max_leaf_nodes(mdev);
>         if (MLX5_CAP_GEN(mdev, ts_cqe_to_dest_cqn))
>                 tmp -= profile->max_tc;
>         tmp = tmp / profile->max_tc;
>         max_nch = min_t(unsigned int, max_nch, tmp);
>     ...
> }

Only for children created through sysfs (create_child), which are
allocated via mlx5_rdma_rn_get_params(). A netlink child gets its queue
counts from IFLA_NUM_TX_QUEUES / IFLA_NUM_RX_QUEUES, or from
ipoib_get_max_num_queues(), e.g.:

  ip link add link ib0 name ib0.8001 numtxqueues 23 numrxqueues 128 \
	  type ipoib pkey 0x8001

The child's max_nch is 23, but the old check compared the parent's
real_num_rx_queues with the child's num_rx_queues (128), so it passed.

NB: This is true only if mlx5e_get_max_num_channels() >= 23:
PF_NUM_PF_MSIX >= 23 and if the number of online CPU >= 23.

>
> The mismatch seems to come from the default set in
> mlx5e_build_nic_params() instead:
> 
>         params->num_channels = min_t(unsigned int, MLX5E_MAX_NUM_CHANNELS / 2,
>                                      priv->max_nch);
> 
> By default the child opens at most 128 channels. The parent can be raised
> past that with ethtool -L, through mlx5i_set_channels(), up to max_nch. The
> mismatch only shows up when max_nch is larger than 128.

That is a different case. With this patch, a child that opens at most
128 channels is rejected when the parent has more. The next patch opens
the child with num_channels = max_nch, so a child with enough queues is
not rejected. In practice, PF_NUM_PF_MSIX cannot be set above 127 on
ConnectX-6, which keeps max_nch below 128.

>
> About "overflows the child's channel_stats[]": mlx5e_priv_init() sizes the
> pointer array by max_nch. That value is the same for parent and child, so
> the parent's rq->ix stays within the array:
> 
>         priv->channel_stats =
>                 kcalloc_node(nch, sizeof(*priv->channel_stats), GFP_KERNEL, node);
> 
> The entries themselves are allocated lazily by mlx5e_channel_stats_alloc(),
> and only for the channels the child actually opens. Wouldn't the failure
> then be a NULL pointer dereference in mlx5i_complete_rx_cqe(), rather than
> an out-of-bounds access?
> 
>         stats = &priv->channel_stats[rq->ix]->rq;

The array is sized by the child's own max_nch (mlx5e_priv_init() calls
mlx5e_calc_max_nch() on the child netdev): 23 entries in the example
above, indexed with the parent's rq->ix. That is an out-of-bounds
access.

The NULL dereference happens before this patch when the parent has more
than 128 channels: the child has the same max_nch but opens fewer
channels. This patch rejects that child as well.

>
> The message also doesn't mention that the old check could never fire. The
> child's num_rx_queues is mlx5e_get_max_num_channels(mdev), and that is
> never below the parent's real_num_rx_queues. The check added by
> 31c70bfe58ef was effectively dead code.

It can fire for a netlink child whose num_rx_queues is below the
parent's real_num_rx_queues (via netlink interface).

>
> A later patch in this series, "net/mlx5e: IPoIB, open PKEY child with
> max_nch channels", does describe the case of more than 128 channels. This
> patch carries its own Fixes: tag, though, and may be backported on its own.
> 
> Could the message describe the ethtool -L trigger and the NULL dereference,
> instead of the TX queue limit and an array overflow?
> 
> [ ... ]
> 
> > diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> > --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> > +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> > @@ -172,10 +172,10 @@ static int mlx5i_pkey_dev_init(struct net_device *dev)
> >               return -EINVAL;
> >       }
> >
> > -     if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
> > +     if (dev->real_num_rx_queues < parent_dev->real_num_rx_queues) {
> >               mlx5_core_warn(priv->mdev,
> >                              "failed to create child device with rx queues [%d] less than parent's [%d]\n",
> > -                            dev->num_rx_queues,
> > +                            dev->real_num_rx_queues,
> >                              parent_dev->real_num_rx_queues);
> >               mlx5i_parent_put(dev);
> >               return -EINVAL;
> 
> [Severity: High]
> Does this break the default netlink path for creating a PKEY child?
> 
> Take a plain "ip link add link ib0 name ib0.8001 type ipoib pkey
> 0x8001". rtnl_create_link() sizes the new netdev through
> ipoib_link_ops. Both get_num_tx_queues and get_num_rx_queues point at
> ipoib_get_max_num_queues():
> 
>         return min_t(unsigned int, num_possible_cpus(), 128);
> 
> The child therefore gets N rx queues and only N tx queues. The parent
> is allocated through mlx5_rdma_rn_get_params() and gets
> nch * MLX5_MAX_NUM_TC tx queues.
> 
> mlx5e_priv_init() then runs mlx5e_calc_max_nch() for the child. That
> function takes the tx bound from netdev->num_tx_queues. It subtracts
> mlx5e_qos_max_leaf_nodes() when mlx5_qos_is_supported() is true, and
> it subtracts profile->max_tc when ts_cqe_to_dest_cqn is set.
> 
> Unlike mlx5e_get_max_num_txqs(), it does not check
> mlx5e_profile_feature_cap() for QOS_HTB or PTP_TX. mlx5i_pkey_nic_profile
> sets neither feature, so the deductions apply anyway. The parent has
> enough spare tx queues to absorb them. The child has none.

No. mlx5e_calc_max_nch() only subtracts from the tx bound when
mlx5_qos_is_supported() or ts_cqe_to_dest_cqn is true, and the firmware
reports both as false in IB mode. With max_tc = MLX5I_MAX_NUM_TC (1):

	max_nch = min3(max_channels, num_rx_queues, num_tx_queues);

A default netlink child gets min(num_possible_cpus(), 128) queues, so
its max_nch is not below the parent's.

real_num_rx_queues is set from params.num_channels by
mlx5e_attach_netdev() in ipoib_intf_init(), before register_netdevice()
calls ndo_init. Once mlx5i_parent_get() has run, mlx5i_set_channels()
refuses to change the parent's channels. So the check guarantees that
the child has at least as many channels as the parent.

> Should mlx5e_calc_max_nch() gate those deductions on the profile
> feature caps, as mlx5e_get_max_num_txqs() does, before this check is
> tightened? Or should the IPoIB netlink path give the child more tx
> queues?

mlx5e_calc_max_nch() should be fix, but in a separate patch.
