Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797148550;
	b=rc29qO6iZb0DglhPgkIqTkhxsfqU+ZlRVPD9VF1jJwmPP7XOXHkGIJRsYPlzAD49v9Ot
	 H7w20EafTjJ2HlG7W1DkOaClLUUs4oK54gTjthGl2eejXCRwFmBGLthToPfxegOD76WuO
	 MMvN7GZzb6STqOhTXwwjfH5BfZBjb7prl24BIXo0AlTyYsVp5JUwA0rL1nFw5O69DnsUn
	 1Axi0cfuetez7GC+PBE9VfdNmmkI4q4hPU/AWzVQF7l9hPGp0vn+MOEjFFyusvi67wYUu
	 Mby5s2pMFJQJKlS6CvjWsYcTKU25WqmCLbuh78w/LJHytbyGGZkut9eAPO6ayys8aTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148550;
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
	bh=a+JLulmMGDtpfHYiIAn6f+8phETECojAH9Z/F/eTYtU=;
	b=q2ns/OhQ7txBXUB7tHU4+FgdMbP26F4rig5j8Jpdv/kBj7MDcK/MJmDqkE1U/UEU/9pj
	 snUdtR4vJlYiTqwDOMXtwTlrPrDs7GCVW5ZrgiLqZDNTORp3WAcsNkJ+vJ1tvNps0zuzD
	 BMYoLHyKqksfU3we3BWzg+cBDcNgSXiMpXjOBReupbFls1bp6MMbl7Eh8fGcnHLKLCB02
	 ibIfTMf79CSdbQEDlEWCDe35TpCggtyZKMX5YS7KmuBvFvA2qsW7DM75t1M0ng/vBGm+u
	 OKHpgp4WIH61lKIDu6B6ctgtvm/qT5CW7L7+gL4vuS732wp+UAyUAs0P2lzUzK5wVSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F6ZY+Uqo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.20
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010020.outbound.protection.outlook.com [52.101.56.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765D2606A330;
	Sun, 13 Dec 2026 07:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765D2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=F6ZY+Uqo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j3wkGKeDSe439eGtG+qDl3apdU/fqDk0EgIWZEPCXMMiHD8PouF7SDip34KNC6Oh1VL8Xj3dwQ3c5N0LjZQJSxW60UfuKlJBM8MCxzulSeZgWalEaGbonn5Ms8sBcQr0Jnff/LYxMqJpCi3CbzRmMVLmTCS5cW+yvSGrKCNNycMY8+Xp6WltxrhWVhzVlEtma8FWHWHIoy34fZOpPU6KwIAQk798I6toytgnWPHAvar5tVO9qsqdyRD0YVD3y3sA0TmhuKyKLaQQTOhR/e5waVRd3ZmDsHcGi4Opet68GXfdqxZgDSxKl1KhDbfyiPlHVjx+JosyQLYiIowlfW2BDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a+JLulmMGDtpfHYiIAn6f+8phETECojAH9Z/F/eTYtU=;
 b=nbzXCuqYtjeSUvJ/0o2FsrtiHIrVxax7qjEm15QASp34I7F5LAU7dHW8Vst00NDEZH3Hs8XQ76QnopI7O64XrYydzr9BGxJhDtMt6sPAjIkH5nXLfiCgsCZn12Fo1V61gQ620wupwqkeTji5TZRd13xCWcCTXn4Hx+tkg5/swrHrJDfBazn05sWIjR/PGU2C2JVF4U27bWx4lccx7vbzUH1RhtwUvzNOXJvNnTVWmNOesZIu34WqsHOYs3HT93wJQ+W74ay5MIQlqejZkhRLwjoIeqv0qxdrCxVdS+Bhc+aiPL50nHUwLv9QoK4LgSGXOAAGwVJcYXMTx2acvBwo5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=a+JLulmMGDtpfHYiIAn6f+8phETECojAH9Z/F/eTYtU=;
 b=F6ZY+Uqo+FEdJeD/C+hUIqU4LRXfQhviR7CNKQgrc5aU9v2Ahq0E0RZgmxfzJ/GbIa2Ok6UGw093NWG0NuhGwHpV3itn9d4qexiagGEkzd16uPa16scVc4sb7CaWrk/We/d/OUnQ/erzQcdURc0oROVWGCBVdRb/IDr7EMjufwMStFsOfuzogx/mBQahBfWUXRAxjZIDc5TK3O1GZMZSy11GO9LdpJ9S59XTmvzmMFlO+Y6XyJ/xiZ+Vu1pqPDlpJhd1Q908ygwMM2PxN62yBrsEBVy00OL8qE2kMJQFVgNx+udcb60Rj3QREFMK+Gpl83uHNWP8UCnZOIGi3LfJaQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA0PR12MB4367.namprd12.prod.outlook.com (2603:10b6:806:94::13)
 by IA0PR12MB8253.namprd12.prod.outlook.com (2603:10b6:208:402::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Sun, 13 Dec
 2026 07:55:45 +0000
Received: from SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c]) by SA0PR12MB4367.namprd12.prod.outlook.com
 ([fe80::2815:8a95:1a44:be1c%6]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 07:55:45 +0000
Message-ID: <5cfb90ac-c925-4008-b0fb-3acefd48f9a2@nvidia.com>
Date: Sun, 13 Dec 2026 09:55:41 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] net/mlx5e: TC, reject tunnel keys without a tunnel
 device
To: Alexandre Cassen <acassen@corp.free.fr>,
 Saeed Mahameed <saeedm@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
 Tariq Toukan <tariqt@nvidia.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Vlad Buslov <vladbu@nvidia.com>, Roi Dayan <roid@nvidia.com>,
 Jianbo Liu <jianbol@nvidia.com>, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261211071934.1730398-1-acassen@corp.free.fr>
Content-Language: en-US
From: Mark Bloch <mbloch@nvidia.com>
In-Reply-To: <20261211071934.1730398-1-acassen@corp.free.fr>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL0P290CA0011.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::13) To SA0PR12MB4367.namprd12.prod.outlook.com
 (2603:10b6:806:94::13)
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
X-MS-TrafficTypeDiagnostic: SA0PR12MB4367:EE_|IA0PR12MB8253:EE_
X-MS-Office365-Filtering-Correlation-Id: bcc40662-c597-4112-e5f0-08df58ee7df7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|261026121527099003|10067099003|261022105027099003|261021123027099003|261022075727099003|261009223027099003|261021135927099003|261021121427099003|261028144727099003|261026140227099003|261102123227099003|6133799003|56012099006|11063799006|3023799007|15866825006|41080700001;
X-Microsoft-Antispam-Message-Info:
	5VJlx+OcckO0614CfuD/ASUC+dWULsvyyV/zNF3me/Hcx8femhbf2W73OAisf7fy+4iHNb9mgKP4MRDGEGuxJ8tOrbiGjrX58UTDUDQNHbPP0dPmxOujh8l/odkTNdpmJ9fGEWz4201C89Z/rJk2sKW8SpxWByIw0XqrB2IyLthm2H9ZaBY6BwV1cfO+wcybUB2pGstfkdb7P0dUlPChuRbHhwUrL4+bdJBxn1XFSiYBYIhw6AfgxmTiG+WFuw9W2KXUtyozAhjYef3SZqX9rl8tJlMMgehWGJDZM46zPAD9ZKlJmDTJjpbtagkd2zRn/7bvtRo08Qz1gqyAMvJDi/hHvoc+2574yChOClix2SbCs3OGe/U+VlTWh468QVGzIfAdieohQ+d0tYENzeuuMYUZpyaNa3Zj8DyJD5WPXLJt3Y8q3wohJU52/1QjkYzCdnAVxYKLgrAotYDP2qcBbErB2tRrL9oWaZffSJppmK50Dl+hqoMIxQK7Cbrt4r9euf54LZiCL1vfWmOLboIBwj/1OQOdMOhDup5IKpFi9jG32TNQ0eQITOPupFdwhYRE4NAr4/QNQekLJ8Ja1dwir7z+T+JvYMiuj9jQCZcYs3x21ipF6vdNagA7ow4nSWc/tA9aIMotjEMVgAxmDjaaKjbJxH4DRCgsmAiJvXui99djRvClSnoj8fXwijpVa0KHVZTMdKUuQ5UQx87hU25P0AO2PRoYMcC6zWB9VrqcPU8KzWhcLWiZJDygxebJ3Sy80eoaZVsKvixYzTbbbNh55g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA0PR12MB4367.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(261026121527099003)(10067099003)(261022105027099003)(261021123027099003)(261022075727099003)(261009223027099003)(261021135927099003)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(3023799007)(15866825006)(41080700001);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RXNFK3hHbkhiNTdtaUpCL053bzY5RDVKQTVnMDY5bUh6bnZ5dUcrdE5udmdx?=
 =?utf-8?B?bnpEbjlaRlJocVF2STlLczlFRVZRSkVudlJPdlhBZ0taaWV2WDgvVS9WWldx?=
 =?utf-8?B?M29TZUF2UmlSNDRFUGQxN0FrZHZSbm5ZZ1k4bTFvcXhSNXJBSjd3cWJwcWlP?=
 =?utf-8?B?eWtieXBldlFZaU9CaER5TlA0ZHlQVEdPZDFjVUhYdDZZQW9sS2RtTVo4Qlpk?=
 =?utf-8?B?MEpWQ0RyWkFjenR5QXc3UXloTmV2bkh0RFFsaTVLK2NCUlJyRHNRTjlTUXBj?=
 =?utf-8?B?NXhKM3R1QmQ0cVpKMmhnU2VBOFU4M3VUVkhtL2dwcEhOSTZyL054ZUR1OFNq?=
 =?utf-8?B?NzFxVVJWZnNxbGU1SG5lRERiY2VmOTd1Uk1yUlowM2xsU2FYTEgwSjNSVGFJ?=
 =?utf-8?B?S2tzeVl6TS9tSWF1ak1IbE9tTlpUcmpNYXVBZGo4bFU3WkRkT0kzdUpDa09l?=
 =?utf-8?B?YVYydER1cVlQOUVOZXVJS2FRUVc1REhOeGxsV05ndlpVOUdWQzV1YWxxWFli?=
 =?utf-8?B?WFl2clJKZVFEdm1mWjhEemlzVml1QTBtNGczbzJqTFdWNFVVd1JxKzhKcDdq?=
 =?utf-8?B?dkRrWTFqK1VSRGVlVXN2RUs4OFcrL2FGN3N3TFlhMGR0L2hzbStObEFuM2kw?=
 =?utf-8?B?T2lLTElDeVk4amI1K3hnVVB1dHRlRW1FYnBtcUlkV3JqNFh6ZkVwQ1k4NWJ2?=
 =?utf-8?B?T3V4NldTcitPdTlwR0FzYjM5THlyRnZjSG95MGo4L0N0eCtxSnZmZVVnVXNl?=
 =?utf-8?B?dEQvSUhlM1Nsa1FEbFdtTTZFUXorWkdQUUJzbFBmM2c4RHJhOUVSUGNWSGxk?=
 =?utf-8?B?aWtkRXlNbjlDWHpnQU16OFJOTmI0M21EajA5MTI2WldqSUVQN0JiZklTYlVE?=
 =?utf-8?B?OTU0L2dRcVdJQlUvVmhvbk1HdEdtRCtrQjFXM2IveEt1MERqYWlKY0R1OFhQ?=
 =?utf-8?B?S0VwRG5SVW1lT2t1ZkJaWFdpSjJUclloWXl1c0xjb3FzSVg0bWZFZzFYR3Rk?=
 =?utf-8?B?VjdSbzBVcDl2L2tQbTcxeDFlYk9zQnJzd283WE5qcVlTWGFIRVRoQm9aZllX?=
 =?utf-8?B?aHNpbitlVnFUdi8xZkZHTk9Way8rc2hiZ0U3YjdCNEljZGphcmJSUEVaYjJ6?=
 =?utf-8?B?cEpTaUZOc1cvbUF4eC9FalVPelRsZERFck9JblZubkRGRXBvRHo5Y21sZVgv?=
 =?utf-8?B?ZFZsejZYNm41Szc2MG1wNGY5c2pydWdlMHp2QlI4aFB6NkNvbnZveE56eTZW?=
 =?utf-8?B?RStmUEpwVWl1eElRSmNqdndoM25xWndramc5a3h0T1NZOTAzdVZIKzdFVmVs?=
 =?utf-8?B?VkpqbFp1NzVSSzZSMTZHMzljVk1JQmJUYTladVpsdkVXNEJycUF0VG92NzJo?=
 =?utf-8?B?NHRINGRCVHZJTHg2YmhWVXk2MDlOaHd3cWJxVWluK2RCdUM2VzNHeWF0a0NS?=
 =?utf-8?B?Z1R6MkNrTHBRUXVzb3M2Y0RwSWYxK1lCSno0VUlaMXJ0dTd5eE1ETDJvVFFh?=
 =?utf-8?B?WWhWSzhQdXh3ejhoeWgyelFHUUpCV056a2ZFS0dsN2c1TjgrVDI1eS9OdHdM?=
 =?utf-8?B?Z0JqVFZUV0N3L3FmOVBkditiRG9Ya3V5UkJUbXR4ZUJHTGlzQXQwQ1Z3UFRk?=
 =?utf-8?B?bWpNd2haams0OVJpeklFaGx2RnVOSHlvSGloWE8vdVEwdlpGRjlyZjk0cW50?=
 =?utf-8?B?ak5sRkZsaWU0UWlEUlJlWTFWU2Y0NDNxUDFUSDB1YU5EbWV1NmkwUzk1dDhz?=
 =?utf-8?B?L1k0UDY0OUIzRmJJb3E2TU5ZTkd3d0w0Slc4bEZJaFdHYS9OSkY4WC84OTFr?=
 =?utf-8?B?Z2Z2NEtMS0VyRHlvSW1RRC9xbzFQTTN1MmROazI5S09JTDJoWmx0SVNLMEs1?=
 =?utf-8?B?RUlqcVhndU1wMS9xSmx2bVNZQTEwL3Y2WHY3NXVOVnREdmdweFU4NEVBM1hK?=
 =?utf-8?B?bjFudkpwenhUV2tGNVRtWFBYRjIwSkdkcDBhbmw0aThOUmk4aXZRMGcvaWhm?=
 =?utf-8?B?Yk5EaGRjWGZIc1ZNZEcxYkxqVXRGSVJCaDZDOFhSSUVpRXdNYUwzUDhJYWZj?=
 =?utf-8?B?NUg0UEczZTJpYXI4Q09LMHhiVHRKd3NPZVNRYjlnWGZwYjBoWlVIMWdXTGZh?=
 =?utf-8?B?N3Nha21vOUxOY3QxeWhLTGVGVkVDNU5PNEZzWmtPaDg0YzhycFVnZWpDYm1p?=
 =?utf-8?B?OHRIcit6SDE5dWtVNjEyUXN5TDlDa0JxNVVWdG1xcDVEdlBXcFlHT3g1SzAv?=
 =?utf-8?B?RVkrRkpjK2dmelhQaTVJSzRid041aGxON2ozajNYb3cwSE16OEhobWF4cllq?=
 =?utf-8?B?YVN2UGxXUDBFZmowMWRNbE9HZmZ2WlU1a3Q0d1dEellIOEFZQVhVUT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bcc40662-c597-4112-e5f0-08df58ee7df7
X-MS-Exchange-CrossTenant-AuthSource: SA0PR12MB4367.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 13 Dec 2026 07:55:45.0066
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IjiVLBGEis+j0Ku54qJfnMby4l6+nEi7qQQgvfXDy+ZlnsNUYGuYyxs7Q+/iShLwmodVLDTT0Y0YLE+SPb27aw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8253



On 11/12/2026 9:19, Alexandre Cassen wrote:
> The list of supported keys accepts the tunnel ones but only tunnel devices
> parse them. On any other device these keys are silently dropped from the
> match. Following rule is offloaded as a match on all IPv4 traffic:
> 
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>       enc_key_id 5 action drop
> 
> Commit 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector
> keys for tunnels") stopped parsing these keys on other devices. Reject
> them there, for NIC and eswitch flows. Both checks take the tunnel keys
> from one mask and can't go out of sync.
> 
> Triggered during code development while preparing a generalized version of
> earlier GTP-U work [1]. Reproduced on ConnectX-7 with firmware 28.48.1000
> without kernel changes in NIC mode and on the uplink representor in
> switchdev mode. With this patch the rule is refused in both modes and rules
> on VXLAN and gretap devices stay offloaded. Not tested against kernel
> selftests because none offloads tunnel keys on a physical port.
> 
> Fixes: 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector keys for tunnels")
> Link: https://github.com/acassen/research/tree/main/UPF-flow-steering [1]
> Reviewed-by: Mark Bloch <mbloch@nvidia.com>
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>

I don't see a reason for this to go to net, net-next is fine with me.

Reviewed-by: Mark Bloch <mbloch@nvidia.com>

Mark

> ---
> v2:
> - Share one mask of the tunnel keys between the supported key check and
>   the new check, as Mark suggested.
> 
> v1: https://lore.kernel.org/netdev/20261209154503.252869-1-acassen@corp.free.fr/
> 
>  .../net/ethernet/mellanox/mlx5/core/en_tc.c   | 20 ++++++++++++-------
>  1 file changed, 13 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 142cccba907e..01a5d2478bcd 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -2690,6 +2690,14 @@ static bool skip_key_basic(struct net_device *filter_dev,
>  	return false;
>  }
>  
> +#define MLX5E_TC_TUNNEL_KEYS (BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) | \
> +			      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS))
> +
>  static int __parse_cls_flower(struct mlx5e_priv *priv,
>  			      struct mlx5e_tc_flow *flow,
>  			      struct mlx5_flow_spec *spec,
> @@ -2732,16 +2740,10 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV4_ADDRS) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_IPV6_ADDRS) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_PORTS) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_KEYID) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV4_ADDRS) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IPV6_ADDRS) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_PORTS)	|
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_CONTROL) |
> +	      MLX5E_TC_TUNNEL_KEYS |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_TCP) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_IP)  |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_CT) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_IP) |
> -	      BIT_ULL(FLOW_DISSECTOR_KEY_ENC_OPTS) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_ICMP) |
>  	      BIT_ULL(FLOW_DISSECTOR_KEY_MPLS))) {
>  		NL_SET_ERR_MSG_MOD(extack, "Unsupported key");
> @@ -2771,6 +2773,10 @@ static int __parse_cls_flower(struct mlx5e_priv *priv,
>  		err = mlx5e_tc_verify_tunnel_ecn(priv, f, &match_inner_ecn);
>  		if (err)
>  			return err;
> +	} else if (dissector->used_keys & MLX5E_TC_TUNNEL_KEYS) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "Tunnel keys are only supported on tunnel devices");
> +		return -EOPNOTSUPP;
>  	}
>  
>  	err = mlx5e_flower_parse_meta(filter_dev, f);

