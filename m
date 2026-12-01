Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132627;
	b=2fDZ1CMOqHpeMqpiyuLXHb0WRDYsCa36ey/F9k9vPmt7e85/O1C+RFwHnuvWuNmFL8iH
	 qr5+ffQ3lHtoDQ9FDDPO0d0bgrSjAPBvD14DMryqIGXpysfNGkCIJID2jUrPc03G53K0g
	 b/ldU5EmS3CAsxbbjuX3oc+WMHIQhJkK9hTMlmB5ADfdYtWdwe6NveoCl12HJrTYcsWQ+
	 MI9jp/gDyP+tYnZJca6MTHI2Y8HYxjWExCfasPpJHkb3Wfi4tm/Tulirw5KTar+FTlu8l
	 NndI9jAdeZpidt3h1J3ICrj9W444jmfzlMX73kpe3hda7uhlIJxUpqUnqrG8BEQeoxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132627;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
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
	bh=wBPDGnP+tOrB3katKBt87R1/YJPtuQdfJCF5TZarjxg=;
	b=TTyo6FTsDeWqJXyio7eh325myMDhSceTxxhawuq38/hSN0afItpl68ZFoBlLOXQ7N/1H
	 G9oSLof3H9CZmdJBHvK4j2EYZedmSzHLWRiS3b4LS92Syg8JOhAM01hhinQxMO1UC4fxk
	 xxdVw+MxjfD2U1DxpfYEqpTGoH9Ku/Dr1HFQ5UZEJRkPIVqoWSOFLGxvzUWomleeeXT5v
	 AqFd1vKi3QxiMwRp3aB85ynj8zmxGdpc1UxcZU0ZkSyTMFIX4FZpKu/OZv/s1xn1CR8+u
	 uDPPSK8M5k4rnSzLd4fqpuTFNXsttHaHd4VUA8PYBq11ShSk7DNtnnGj6hlN4cLR7pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YXQX2gm2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.18
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010018.outbound.protection.outlook.com [52.101.56.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DD11606A336;
	Tue,  1 Dec 2026 13:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DD11606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=YXQX2gm2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TqBJzzFoQsIelx+tMfMkA5YAY6XXlPKyq1XR79KT1A3M9+vjorOUFs4r0oREZ17XWcKVhG1wVlTanA0xvUdDwgnaiBKYfDIUQU75uDSuoK48YvrxQ2a0JShdYzygMNPh3xtmrxqzJOFFU+G64eeL8r4CKZyhjfHf0RVU3CMKuIXlCZeI4Si17NC1eqSjp3S3hvFGk8Qy4pqxl5MlWl6tm5SScLbz/ppV8Tq9UOBDTzFCcyzdw+d/kkkigwR8lK5/Co/m8vSLT01/wrBuXcvBET603i5ZdEruMbkgGydvRAHZmwVw9o8LW/y3s0HDVejQ2ATbAqLlPrlY4NW/t6RKDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wBPDGnP+tOrB3katKBt87R1/YJPtuQdfJCF5TZarjxg=;
 b=qHX2qT0P4N4AWhEQ7V3Oa+2y+1+diAxI+fNWpzh5T3Q8nQe3HWpmXFcVzfCMKp4vcxLcjxAqu9+nXPEbVoz0/FsoF2nFskB0GJMbkmvWuEv1URcjU5F9GRuUFE6MIx/E2iD6/UBfglXEnACgyfKDN0dZHBxrfeJM4FGyDilAYOqhss1euhkGxsPbWPcT9KObllCOCNjzb6MyjD4pd0spEAx4QVFVU5G0JEZkzRXZiyH+NPTPAjfVawLA5F8N30U3rOfdvSZNx15P1uEZ2wUPL2NO9fuEaMHsO8VLaNHydE01zo33ar4G00cnta1cQ2uhugrv/AwIpj3brk45OnTd3g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wBPDGnP+tOrB3katKBt87R1/YJPtuQdfJCF5TZarjxg=;
 b=YXQX2gm2B52DTbTXwCI4oV4Bny1FQYAvJOW8RKqeHpYl5iVxzOL32HVDLB/vOhEFBbX5KYbaa8cHGc9mwH2gvpWI/avCrFqahi5R74xhMQvbD8bMxWqIdYzqT/r4/SEdQQFwlX+FcIvErkRUVgHZdffQvgDxbTrSGcg8DJ7zqWzwsGnF6RbPr5xvs0J014xkPwsgMeo3N8ZMQxcEN9gEroUWJtIA1AZx5r5GUPCsMZt5zJbpUvX/0HnYy1ZsMBqT8bh30m5xZcHRvWRsedGQlsUqEJaTbXbqtmzyozxOgwvoGGiTfeZqTtX7lXQUeZZszelqQu/NA7lwXoGq2EEF0w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22) by SJ0PR12MB6807.namprd12.prod.outlook.com
 (2603:10b6:a03:479::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 13:43:40 +0000
Received: from CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205]) by CHAPR12MB999248.namprd12.prod.outlook.com
 ([fe80::4972:8062:d74e:b205%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 13:43:40 +0000
Message-ID: <832b3e4b-1184-4b06-a8cb-69b30fe2756f@nvidia.com>
Date: Tue, 1 Dec 2026 14:43:35 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: Report a down device as -ENETDOWN to queue
 restarts
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org
Cc: Stanislav Fomichev <sdf@fomichev.me>,
 Mina Almasry <almasrymina@google.com>, linux-rdma@vger.kernel.org
References: <20261201113925.1245805-1-bjorn@kernel.org>
Content-Language: en-US
From: Dragos Tatulea <dtatulea@nvidia.com>
In-Reply-To: <20261201113925.1245805-1-bjorn@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: FR2P281CA0079.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:9a::19) To CHAPR12MB999248.namprd12.prod.outlook.com
 (2603:10b6:610:2ff::22)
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
X-MS-TrafficTypeDiagnostic: CHAPR12MB999248:EE_|SJ0PR12MB6807:EE_
X-MS-Office365-Filtering-Correlation-Id: 19068fe3-3ed8-4e34-14a8-08df4fb11bd6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|376014|7416014|6133799003|22082099003|18002099003|921020|5023799004|10067099003|11063799006|56012099006|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261021121427099003|261009223027099003|261026121527099003|261021123027099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	JpE74Wfkqy99YyIu44wiltMG2vj+mOZjTmsHGItyn0LtjEawuKd00rHG0jmE+B7f0IiPieOmNYn8kwPHpep3EqTLFohXGhQijbHsiQ1B06Z+2aG9BpNKZyYfVGAgjKhWNz1Lc9GEUdM/tnzEoageEm+NLzqMaORSG0qCJ+wu9qcGg9H/oyDsqdFowwtiE/ZL5PBkF9nIOPwnhT3yOQDGBH3SBHHLBdqB4dxuuUA5kzC4tQaVXngL4pBb0mTZUEocns0aqGtQmdAsZVqyAQGszUGkqAt009KC5ZkJx6y0V1imvPwHE/ekEh9aobZpRDc2gZAqYNzUXOxCh2MP5+ysoGDgRQZDVAviihrp9376hv/8Iu77G4v+h3RHDJwYelJV6esCHpIq1fiSftnLlTJY/0DqiZNI42VFya6P8HwFvGJayxGSU7wpLFIrLdWJPqxWTdTsGi347xs8IIOgcn3HkU0phSjJGDMVRV0OBwp108zJ/uayPvAnm84/ahLHNmJlMn7GKddqqm2ZFGf6AFzGgZUpoCDcOUYc6t+Fr7r/TILieNXQ5LP4JoXZx53iIvXoUKFLesPRc61wx0DLKAtCCu4Jx8rTnyv9h+hotDfUSlo+i7OHrAjYX1YxwuwESFixtzyY/H0fBSCjgcfpJBon1FGO7w+C8LjFHjXPKzQiDxdyAl13ZdOHtE0V0VMQ0h04htlC7yTcCz7+5FfZVvYQCA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHAPR12MB999248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(7416014)(6133799003)(22082099003)(18002099003)(921020)(5023799004)(10067099003)(11063799006)(56012099006)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261021121427099003)(261009223027099003)(261026121527099003)(261021123027099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NDYwK21tdnJVckN6b0hReDY5c1VSQXNmdVVTVzhZK2E1SEtybGVUY2NHZjBo?=
 =?utf-8?B?TTRQc1E5RFh6eUZTSmZNUVVYNlBYOHJmdDRuUE1yY2FrSENKdVpSYVV1dlBF?=
 =?utf-8?B?R3N6VkdMekRLUEl0UHl4UXB2Ujd0MHpvMkRCdnpLdTdtekNCbmJMclFTWDN4?=
 =?utf-8?B?Q1NZQ1JTMWoxK0tTSXJ4bzZOOUxLVmQ0TDd5RGVPdmxoNXl0bUtrRWpYSURt?=
 =?utf-8?B?Ykl4N2FnaEVQTlphb1RkbVhoaU5rMWxkS3RQc0l0Z3RRN0NENndoUnRLN1Vk?=
 =?utf-8?B?clgwN0gvNUt3RWJ6V09FYXZpeWVOeXRQZndVOG1yQWtVUjZLdFhTRlc0MnJF?=
 =?utf-8?B?UlZncFRtcWUreWpXRDJrU0ZGMHpKVHc0UkduWVdLdmJGRTZOU2Q1QzlTR21X?=
 =?utf-8?B?L0kyYVBrRGJ3N0dYYmNaQzdxWHA2b0Q4L1E1UWN5VnI4dE5TR3M0ampuVWk5?=
 =?utf-8?B?VDZWOHVKZUxjcjNtN1NZNlhBYmJTNHNreXpKUWpBTHYyTStJRUFUdzdTTWlI?=
 =?utf-8?B?V2g4Yld4WTFpYzBlaGlDc2pVdjlSWTZlekE1NlhEeENXeGI1cWtJVEhVRyt6?=
 =?utf-8?B?eDY1eFN4VTBuYnZMKzEvMDMvcnJXZzN1N2l3bXc5TGxDcTNvdDJTeEFiMk5o?=
 =?utf-8?B?T0RGYnRIY0ZXaTVobmowQ21XTEVBRzRycnVhQjA4L1AxTTlaVDluc2ZDenlm?=
 =?utf-8?B?TDBRSnV1UWJzZmRnbDAwV3ZpbEtHL2xZODhNeXVhb3d1dk5rZGRuSDZnVWlN?=
 =?utf-8?B?cFVsSTZWR1VXUnYvdExNZ3NRT3hSSFduY0xTVXczWFRrc0dHRmFkb1RPQWlT?=
 =?utf-8?B?dW16U09Td3VGZ3czS2NjYTRlYkhhL3VXN0RwRjF6QndtR0cxajZROTZ1ejhS?=
 =?utf-8?B?a3lUTVpyd2ZSSDcvaFRWcnAxdTROaERXQlduMGZxa2V1bFllSWkxdTJvZ0ln?=
 =?utf-8?B?SldFN01DMlhhN2ZCWWVaWW9PRm1Yb0t1NkRZdW16cG1xZHNaQmV2aGxZWGFa?=
 =?utf-8?B?azJSYlpnL09oOEV6OGlvNEdvOVhjTjdZWW9qV1cxcnVHUlovc1NTZEJlaXZi?=
 =?utf-8?B?MEdaYkVVa0ZURWRtMTVEVDBaWkVjU0l5UnhWVVZUaCs2QlhkSkRIdk9iblBs?=
 =?utf-8?B?RFE3cjdTajJadUtROWpUS0FoRU1JSnVobjBlTzNPclMxTnhEeWxaUEU4VE1r?=
 =?utf-8?B?dGMyY3J4VXhPckdmcGxVREdXRCtFOW1kQzlUZXJTS0ZyQXQzYzdlaGExTjRv?=
 =?utf-8?B?VDc5NVpPemxGYWd4VDF0cHBDNUQ1VlVjSFJKZG5MZWR4bXRzbDcySWxoMmto?=
 =?utf-8?B?WHYzaVZSWkNUSWNqb3ZGa1hjN0JuWjY0YUhWQk1lOERLOWEyb1FIN3Z2Y2ZP?=
 =?utf-8?B?d29vcVdiQXQxZzFXazdVcXhhRHZyV2l3bVBPV21PcEpFVEQxNDJFaWc0NDhR?=
 =?utf-8?B?MkowU3c4UWNMak16bHMvOFUwR1lOVVZuaUF1TnNLM3daYkxYU05MK1pZU1p3?=
 =?utf-8?B?UFBpUmZ6VlpFb3E0YmpzSk5wUmJrQkVSWUR6RGtXb2tUdkNMN1R0Vko5UHJW?=
 =?utf-8?B?STRnS2Uxc2g5RzgzY2djOWYxdm95dXJnN0lhZmRHL1o5eFhOOG1IY3pSK0dI?=
 =?utf-8?B?WEdIZUpDZ3FQdXB3QVhNSEVneWptSFY2ZWJoMDRzTS9WdGRWQXFaM0h2NVBi?=
 =?utf-8?B?VmlCNHd6ME1xTlZFWW9zYmp0aVZ1RUZDYXBpOUNoNTZyRGdKMHZWOTdMMUV4?=
 =?utf-8?B?bEVMamdiQS8za290eGNLeUtwQ3RpRHRrTUJxbWRHdWorbXNTbVJncVpHM3Ur?=
 =?utf-8?B?SzZsZzJBZmxObkF1TTlacmJLNWZ6YTRIZ0pZZjFqVzM3RFZ5R2tlUURhZnE4?=
 =?utf-8?B?MjdHYThlWkM5MUdPam15V1YwcTlmbzgzVzRONWd6UkRZaUNxVXhPYTQ0Vld6?=
 =?utf-8?B?RzdmQ2h3V3c1RFEvK0lZSGdyOTNIdWgzVnVBQWw3VFJ0WStwRVRaWlR5ZHcw?=
 =?utf-8?B?Zkc3ZURYaDcvZW5kMUNHN0pjbDRXZVNnTWdMRldnMmJHQnU2dms1UENLaEYw?=
 =?utf-8?B?TTNpYytqUXVaYlltekkzQURqQkg4eTlkeGwyMmQ4SkpDSVJrQTBFWVdiYzlL?=
 =?utf-8?B?cE5nRGNTeU1KOFNicHlJdy9HZDBReHpJQjkxM04rYXlrc1RRYUlCSTJqTWtN?=
 =?utf-8?B?VmNLa25Gb21uT1AxZndKRWxRdzV3Q2gzTHJOZDJZcXNRTlFLYkZpVEtUclhK?=
 =?utf-8?B?Q2hlcWh3STdGeFNvYTVHdGp6SXNYUEdRT2lhYlBPOHpLaWx5ZWFHdzVINDdS?=
 =?utf-8?B?c2g3Vmpvdms3NXlqdXRwS1JWQ0drSVN0ZEdUaTE1NDFFWlNYNDUyQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19068fe3-3ed8-4e34-14a8-08df4fb11bd6
X-MS-Exchange-CrossTenant-AuthSource: CHAPR12MB999248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:43:40.5674
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PbXkQ8ADw3hndssrUACZQxu8blA1plgEGEaM1AVlaNTKzQrarObr2g/b4E74DHMQsdpW+XKGS2lpXwM6ZlFmTQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6807

On 01.12.26 12:39, Björn Töpel wrote:
> Unbinding a memory provider from a queue of an mlx5 device that is
> down triggers the WARN_ON() in __netif_mp_close_rxq(). The core asks
> the driver for queue memory before it checks netif_running(), and
> takes only -ENETDOWN as nothing to restart, see commit 34f71de3f548
> ("net: avoid false positive warnings in __net_mp_close_rxq()").
> mlx5e_queue_mem_alloc() refuses a device that is not open with
> -ENODEV:
> 
>   WARNING: net/core/netdev_rx_queue.c:303 at __netif_mp_close_rxq+0x18f/0x1b0
>   Call Trace:
>    net_devmem_unbind_dmabuf+0x150/0x260
>    netdev_nl_sock_priv_destroy+0x11d/0x160
>    genl_release+0x107/0x130
>    netlink_release+0x8a6/0x13f0
>    sock_close+0x9c/0x1d0
> 
> io_uring zcrx unbind takes the same path.
> 
> Return -ENETDOWN for a device that is not open. The core has already
> cleared the provider of the queue when it asks, and the device opens
> without it, so nothing else changes.
> 
> Found by code review while adding a memory provider to mlx5.
> Reproduced on a ConnectX-7 (firmware 28.48.1000): bind a devmem dmabuf
> to a queue with ncdevmem, take the link down, then kill ncdevmem. With
> this patch the same steps are silent, and the device comes back up
> and receives.
> 
> Fixes: b2588ea40ec9 ("net/mlx5e: Implement queue mgmt ops and single channel swap")
> Signed-off-by: Björn Töpel <bjorn@kernel.org>
> ---
>  drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 227695dfa51d..43ca52c55297 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> @@ -5735,8 +5735,11 @@ static int mlx5e_queue_mem_alloc(struct net_device *dev,
>  	int err;
>  
>  	mutex_lock(&priv->state_lock);
> +	/* Core takes -ENETDOWN as nothing to restart, as when a memory
> +	 * provider goes while the device is down
> +	 */
I'd drop this comment. Other than that:
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>

Thanks,
Dragos
