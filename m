Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978014;
	b=f0fkDfB54S1AGDkbA2H23oqFsC+5mK2AKaqie4xlxTU2j4orGU44GYXP6dAwjyj6/kxu
	 F0pYqsPMfFBliF1J2R1XO/64gPbbES2RPvNhk769ZZLct3tA0scVP2L0r2wJwYMqT+fng
	 Ym/VK+86FB2ONiR76D0dYyzPGRDF0d6ZwJinvhaAhgEVzd7rTu5UrkQ9YiMSG8GtKM1Ss
	 7tugy28VZ7ZEJoz/G2p5SNjL+LdWp/kD7va566XpocrVany6RZnFJnmqy2IlN3I6squY1
	 iPWdv/s0AxKGoKGIFFfAgEt+IKeMkjUHi9ffWgrwJkNm3pm0mp/RR/lhnGz0voVUwHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978014;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Date:Subject:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=GgDTsTsZ9jWjGx+lTGKoNgQdL4HYuYSSvO3IbF2sXxw=;
	b=KCBHWh3O0geI+NqWBOjKMQiYm95pOc3s0U8i4SG8y9TppJ4/SeNtetVydzX5z2sTJc0+
	 Ev6uwrnkzuDOBh1PF0P9pQHdO4hTySKCqvHXdTrWYbT9FAjS82l3DHJl0GJQKf8Z5MQku
	 rzpm9W9KqI+Stro+hEnySUpSZ83Aux+PzSKkiss8hVwJk/dVfqC/8m8pTvJ+CM9bImKff
	 dBVgbyRsTmbtaNp6uDpYioF9Z2eVt5IoYczxrz5o+zPxIuQirU/ypiZylriXSW+0k85tD
	 doQ27SjzddFFl2F/Ouuc+4UV5umNVhTthbhFJpJluOj9PbLR7d3SxPE2EzNSS1loXxQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uapk1uIu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD9860A2636;
	Fri, 11 Dec 2026 08:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD9860A2636
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Uapk1uIu
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GdJlCScYD47fm+60nYBHdmadZLuUNsx7QnLAz2hhVnPVNo9Ytq7WQdCnXbcidgICzQG/jTJr9NWbTce4+13EKgr9ATCCtBUHuyqhCO5GwPCHbueIlpR3B+9SW7YTfIX8X5MBWTAErGqrn5WKI48xFH43XEAzdqZe6kEl87Y2g60ESQTuJw46kWsHvV5POzP7RJm3rG4xCCoK7k7xfrhb6n2v8p/nAK/rMSe+S6Z0xaDBD1+of2QS6KlTAss9AgXaLwN2besAi4LN3iH+zzB/Wwn6JiPBRixmsS8zS8KklF5D3ZHGkJxIJkHEKu3BpLxUzRiTuNIPIBC31BMVqUvc0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GgDTsTsZ9jWjGx+lTGKoNgQdL4HYuYSSvO3IbF2sXxw=;
 b=LHMdf3en3lBKYQcyAnjj1OxVToDABfywQ+ANwrfG14v0dVHpzIOs6yv7PnBu8qeaSLuXYCbrxhoJ7CNEmccyh/I0Z94GvPw5pZqGyAhRwaCaz7IgvFg9FXZol/lfhgwebGKROXeVOVrgQmnfU57DOYQ4CKNfEne0mxWFPEcEO4z7LFPMeES82NVvokFwZWL856U6f3+rWVTMMGYutkVJ50aJAGvxETkfu8k2Z24mb6ixXQofcA20kR+Wc5zDYLonUhdGWrzHmP/ayNASwLARj+GHAmkyAZsPqBgvsL9EHcNgrBiG6ZQay+4sEGbJ56ZJxWoEZzkeLX3kMy/zN7azXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GgDTsTsZ9jWjGx+lTGKoNgQdL4HYuYSSvO3IbF2sXxw=;
 b=Uapk1uIuCf5nezlnCIU6AfxVu4gJVRCkAdfsp8rOsSRTidb1YidFvUk3QdbSWTPX/TdubaCJC2KvUz9gpPqW+nETd36og/RFWeuffM1nWqBKo5FWYhd2PXoyAEJA9y2pbATIcIeg+Qswyp1pwi40Qo2/Wl1qen6gPX+6uUPsILeJAcsvab1F5ijfBs8UbjatnJRUoq6tNKwRcwPurglGwovyMabnglgkgJFtLdcPJtfN3KagIZCHBGdOrMh3vG7ePx4HTRY13h0ItQbXYKltipR3PtnX2BdU2oVr4cPK33G4u6js8HC78NgXF3uASf/qhTrhh7vMcWI/xND4oXv/bw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by MN0PR12MB6317.namprd12.prod.outlook.com
 (2603:10b6:208:3c2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 08:33:23 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:23 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:05 +1100
Subject: [PATCH 09/17] dma-buf: Allow exporters to map with the
 dma_shared_buf helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-9-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
In-Reply-To: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
To: Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Alex Williamson <alex@shazbot.org>, Kevin Tian <kevin.tian@intel.com>, 
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, intel-xe@lists.freedesktop.org, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hardening@vger.kernel.org, kvm@vger.kernel.org, iommu@lists.linux.dev, 
 Alexey Kardashevskiy <aik@amd.com>, Mina Almasry <almasrymina@google.com>, 
 Baolu Lu <baolu.lu@linux.intel.com>, chaitanyak@nvidia.com, 
 Dongwon Kim <dongwon.kim@intel.com>, 
 Felix Kuehling <felix.kuehling@amd.com>, jhubbard@nvidia.com, 
 Karl Mehltretter <kmehltretter@gmail.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Xu Yilun <yilun.xu@linux.intel.com>, zhipingz@meta.com, 
 Danilo Krummrich <dakr@kernel.org>, Vinod Koul <vkoul@kernel.org>, 
 Frank Li <Frank.Li@kernel.org>, dmaengine@vger.kernel.org, 
 Alistair Popple <apopple@nvidia.com>, Jason Gunthorpe <jgg@ziepe.ca>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=9447;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=7cp8YtXhwODPc1rcS263T0S7KBmhRV9XqsoRNt3d1sk=;
 b=AXWqtk/ZkiKjOQp5GTm5hKinFf34KCy7geVePnnvEsT6wYbvvaqyC7u0oJaXapkl77zwDGwQp
 rXd+gDZ1YrxBvBc7kvX3wYG4sq0zEK8TTEIYt+S3Ecir4qKCPdwzZjg
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5PR01CA0044.ausprd01.prod.outlook.com
 (2603:10c6:10:1f8::7) To SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14)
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|MN0PR12MB6317:EE_
X-MS-Office365-Filtering-Correlation-Id: 6647acce-a5cf-4aa3-80f3-08df57616b0e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|261102130727099003|11063799006|6133799003|261009223027099003|261022113327099003|261026140227099003|18002099003|22082099003|261026121527099003|56012099006|921020|261022075727099003|261102123227099003|261026130827099003|261022105027099003|10067099003|261021123027099003|261021130227099003|261021121427099003|261021135927099003|261022115727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	2xz1pMMMb9XlgZ9S3uxy1S9xS1/JsUvmESubTwiO88Xd+EOaVkugqc2Sq+db8Zn5lmt3XyYTr4Pe+6U+nJ0V1y6sHyDxFEUSCj5e7do9QNJYBX7JxjYlIPsa8iO/2d5TV4hjA8xGSxfRs9COCPQDMKbYmvXMvtYEWFcEEGpnwweUc7jmWPoHeJHkvHTu7G2ybDDBrz5Wg+Ap9aW/QW75DLrQLEvAJP8E2pxBjhB9JTOj4rlXxPiNozNgqMX+prqwEqW+X/TgpdeL8x3WRLNa3q/eTG0hd9WT+k5PiPH44+SmZfqoX8kJYW/rOvQl2sP9bTH8cMnCxNVtxt4DOA2m+IcZkD37VDGyY71rqfAokvHi1FTXH7SUwtKuPX/QU1XaMP4RBNg+2I17Js7Ze5d/YtjqhBGD+5xVpsl6K+y3Mo0rvwjY5BZ4T0lEc2vchlLiqlChKIgNsVY9Sx1+0asHiAH59AJdfKG8GkH8h985VySUOIp48lDGnHENpVawE64UDSuv6VcFUFmEvznIE18J+EEzDOiswC6Y1BKGxQbhGBT3GJIyO0Vc9XoQCqUjZzwfE5oXziiWoZZdSXhM6iaEiZ0TTHc4/v/g6kSZnpLAZNu9bHXsn4PZWcxme1LoSVKJ0V4YWf151HxFI9Jifevm5z08BKjUxdMqg8yYAvpHviaxAVQkKGCoSeFlL6bRVG5qsvWEQTEdZTWgdWvZ990gHA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(261102130727099003)(11063799006)(6133799003)(261009223027099003)(261022113327099003)(261026140227099003)(18002099003)(22082099003)(261026121527099003)(56012099006)(921020)(261022075727099003)(261102123227099003)(261026130827099003)(261022105027099003)(10067099003)(261021123027099003)(261021130227099003)(261021121427099003)(261021135927099003)(261022115727099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ci9BZEdsWUpUVFZYa2NpcXVaM2Z4b3h1eC90RkJrZGNuRHFlTjQxVnNCemE4?=
 =?utf-8?B?UHRYa3RJZmJLSGpUTktGa3kzM1huZU1Bc1lTOE1jbzdZRlI0cU5BYzdBQzVw?=
 =?utf-8?B?b3I3RFNVNVlKU29sTXhjclNqbm9BSFdReWdkdXYrMzdFNnorZWp2N1htS0RE?=
 =?utf-8?B?SXpEKzhoMnZDTXNhVkEvQWtHMHpYZXEzTG1RK0RnV0E1YzdOTW12K0djWjVO?=
 =?utf-8?B?N1hZMWx0RVVNVk1rV0pOM2JOeVZTMC91ekNveWZ5SGljdHVpd3RPR3B0VVI4?=
 =?utf-8?B?b1ByRGdPV3YyTGMzTVY4S25KZlpiTjRYMFpuek1pTTR0WEpFNHZtYnd0OFRC?=
 =?utf-8?B?OWpVb1FvRWJERFRYS053S2tBTVBsckR0ZHRKNHRpeTVYV2VsdGpXdHdZaWhI?=
 =?utf-8?B?M2RteWRUQjNUUGgyeDdMY3lQb3BMZWNKVGtvUjZjanVoazJIY2NJeVd2VUFV?=
 =?utf-8?B?MG9aeE9ncFQzeVJVdGRSWWZIcDVFNk9RRStnNXdwY2E1blAyMzhyd2luSmg4?=
 =?utf-8?B?UHRJYi9lQU5hNFMzbUZ1cnc2THh5RG9FMVRxcjB4UmVZamdKbHhXenlnZHlw?=
 =?utf-8?B?NlJueWtnTEM1bDROWkdZY0tJblZrbXZPbHNvNm9lQUQ0QlI4Yzd0L2gyVUZh?=
 =?utf-8?B?Ry9sam1HZWdBVS9FY0tuek9zaFIyRnJiRzNSTE9xaFNiMDBIUkw1ZGJ4RVgy?=
 =?utf-8?B?alVMbkVUazRGZWt4Wi96OVNxeEFsY1lScFdteWs2RnhqVGN5Q3p0VWhvSE96?=
 =?utf-8?B?RjdkMXJNVjNJUERZb1JhbWZ2MFl3dkY2SlBaL1kzalQwQStIZDU1WGxTZDJD?=
 =?utf-8?B?SkM1d3BKb0hGV3ltRE9FSE1RZDRIcjFEbDU4MDdVMXFhM2hYajRHLzUybEhI?=
 =?utf-8?B?SEdWbVhuNnRZK0ZJM2RFRm80aFF6TWpiOVJqVkhUY3Bra0JvSFBKdnUrMGwy?=
 =?utf-8?B?UWhVb0hDTjV5K09lTlh1cUd3WFY2N3N3M2FLd0h0QmZHUlZqRG5VZ3JLQU1J?=
 =?utf-8?B?TllCaHVmNkJuL014T3Q1dmlhSU4zMnMzS3VmZ0YyeGlpQWN6SVdjazRFNUhQ?=
 =?utf-8?B?bE9kbytVKzBoUWFYdnRUclJFRko4cTJGQVZ1VFQ4V3U1Z1VHOU9wZjlnR0lH?=
 =?utf-8?B?UkFsQU1ENXNqSitscUdGMXlCeUVvM2tWZ2JGYmpLOEszZDNDTnN6VnB5UFd1?=
 =?utf-8?B?ek1kTE5lZjlqUFBSbGwxT0xwQWI1NGY2L0RuK1E4dm80RXdZUkl4eDNPRlJp?=
 =?utf-8?B?LzV4T3pkTGtaemxIaS9sNGlIWDE2YjVSbDU0dEpLNlI5UXNKaW9JeWMvaVdP?=
 =?utf-8?B?Qlp0UDdhMHBtMFg0aU96WUpjYXR1cVNqT25uYlNNYjVUeityM2lVdG43VU40?=
 =?utf-8?B?SkJ3UXVocEk0OEcrTnluc2RjTWlOWkhJa2JJaHpxZHZSaTZ1YWtpaUpWWVY0?=
 =?utf-8?B?Sml6TllKb0QyV2NRTkNPSFlQWVUwTi9LWDZoYkp5a3pKQmtSeGFiTFBnQ3hO?=
 =?utf-8?B?YTVhbzAwRXpwanZ0MWt6VkJlWHRyRTJIaVUyb1JqWkgzblcxMUNBRWJFNnlG?=
 =?utf-8?B?RTFsODh5UlYwa2ludnBreGlUcUx5NW5WaitYbXVtdlFqSnBsMUhjUkIzd3Jj?=
 =?utf-8?B?cWRxc2RoMVFObHc3R3RpUGRlTld6Zks1WnNhSmdOM3hIVVU4MDNwRTYzdWpq?=
 =?utf-8?B?eTNyZm5pVXpHcVV0azc2VUlEMjlEYTltUm5GNEF1R2FjQWwwMjF6YUt6SHJx?=
 =?utf-8?B?M1k4ZWRGRUlRUXhnbjFGcFphL2x1MkZNTXdTdVRaQWdFaWZwZGExcUUwZnhi?=
 =?utf-8?B?Qnd2U0pLMlRjTERETzlZT3pScGEvRlBlWXRJMmFMenpRbEc1b1BOOHJvQk1J?=
 =?utf-8?B?VWZsOEwycDRPdERHbElXVHhQaURJbjErVlRBQkdKeVJ1SXlDaS9ONUIyQVZq?=
 =?utf-8?B?eGlVOE5XR1pWYURtYXVQaUNkZm43bFhaNTk5WFRXWnhaODNnWkRVUXdhZVM5?=
 =?utf-8?B?UTVNbE1FUWhTYXJKaE9HM2lRSjNIRk9ZZWZCNlV5RE1KM3J5bGMrK3BuT2Nj?=
 =?utf-8?B?VmFVZDkvbnEvM2s0WTJDWVFkcHlJMmRTNEZYMkFpNkpmMEFOL2pSa3llOG5T?=
 =?utf-8?B?VjFUcnNVYXpUSGpyT0R6N1FyQ1U0UFB1NWFLVHVIaEMvUTdYWTU3R3ZhYk5x?=
 =?utf-8?B?VFV6Y0VwOHIzMGhZbDdjS3FoN0NWNnFhWWIwbnJmd05PYmdsY1VvM2tFdHZ3?=
 =?utf-8?B?UkphSHVEb0VnalowVEhzSjh2K045OEgwMUovN2dtVXlSSHkya3UraG5xUlNw?=
 =?utf-8?B?SGNxM0ZNeGcvZGpsM1JJSkozMWlvaEk2aVg3Uk15bUpCd0c1bURtZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6647acce-a5cf-4aa3-80f3-08df57616b0e
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:23.0528
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OQJOlHZJLppY+qVpvOeaT0NrgK1J8rQCPuZDgtBHcBjIr9e6SlJ6MAiWbDsBix8uZQddPIPRESoaaBKN04U1Qg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6317

Currently exporters must create an sg_table even if they can't use the
DMA API to create one. For example vfio-pci and uverbs export MMIO which
doesn't have struct page and call dma_buf_phys_vec_to_sgt() from their
map_dma_buf() to create it for the importing device. iommufd, which
needs to program domains itself, reaches it through a private vfio
interface since no dma-buf API provides the address of a buffer.

Add a second type of dma_buf_op which allows exporters to map with the
dma_shared_buf helpers instead of returning an sg_table. map() is passed
the types of mapping the importer accepts. The exporter uses the
dma-shared-buf APIs to create a mapping for the importer. These allocate
a struct dma_shared_buf holding the result, which map() returns. unmap()
frees it with dma_shared_buf_unmap(). An exporter implements either one
pair of operations or the other, and no new exporters should be added
that use the old ops.

The core does none of the mapping and does not allocate the
dma_shared_buf. It only calls the exporter, so the exporter decides
which types of importer it supports and owns what it mapped the same way
it currently owns the sg_table map_dma_buf() returns.

This will allow for the eventual removal of dma_buf_{un}map_sgt() and
the associated sg_table handling in dma-buf exporters and importers once
all have been converted to use the new operations.

Co-developed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-buf.c | 87 ++++++++++++++++++++++++++++++++++++++++++++---
 include/linux/dma-buf.h   | 39 +++++++++++++++++++--
 2 files changed, 118 insertions(+), 8 deletions(-)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index 9251851fcdaa..d3ebe4d48e09 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -33,6 +33,8 @@
 #include <uapi/linux/dma-buf.h>
 #include <uapi/linux/magic.h>
 
+#include "dma-shared-buf-priv.h"
+
 #define CREATE_TRACE_POINTS
 #include <trace/events/dma_buf.h>
 
@@ -714,11 +716,15 @@ struct dma_buf *dma_buf_export(const struct dma_buf_export_info *exp_info)
 	int ret;
 
 	if (WARN_ON(!exp_info->priv || !exp_info->ops
-		    || !exp_info->ops->map_dma_buf
-		    || !exp_info->ops->unmap_dma_buf
 		    || !exp_info->ops->release))
 		return ERR_PTR(-EINVAL);
 
+	/* Exporters must provide exactly one of the map and unmap pairs */
+	if (WARN_ON(!exp_info->ops->map_dma_buf != !exp_info->ops->unmap_dma_buf ||
+		    !exp_info->ops->map != !exp_info->ops->unmap ||
+		    !exp_info->ops->map_dma_buf == !exp_info->ops->map))
+		return ERR_PTR(-EINVAL);
+
 	if (WARN_ON(!exp_info->ops->pin != !exp_info->ops->unpin))
 		return ERR_PTR(-EINVAL);
 
@@ -933,6 +939,75 @@ static void dma_buf_unwrap_sg_table(struct sg_table **sg_table)
 	kfree(copy);
 }
 
+/*
+ * Call the exporter's map() callback to map the attachment as one of @types.
+ * The exporter allocates the mapping and frees it from its unmap() callback.
+ */
+static struct dma_shared_buf *
+__dma_buf_map_shared_buf(struct dma_buf_attachment *attach, unsigned int types,
+			 enum dma_data_direction dir)
+{
+	struct dma_shared_buf *shared_buf;
+
+	dma_resv_assert_held(attach->dmabuf->resv);
+
+	shared_buf = attach->dmabuf->ops->map(attach, types, dir);
+	if (!shared_buf)
+		shared_buf = ERR_PTR(-ENOMEM);
+	if (IS_ERR(shared_buf))
+		return shared_buf;
+
+	/* Exporters must map one of the types the importer accepts */
+	if (WARN_ON(!(dma_shared_buf_type(shared_buf) & types))) {
+		attach->dmabuf->ops->unmap(attach, shared_buf);
+		return ERR_PTR(-EINVAL);
+	}
+	return shared_buf;
+}
+
+static void __dma_buf_unmap_shared_buf(struct dma_buf_attachment *attach,
+				       struct dma_shared_buf *shared_buf)
+{
+	attach->dmabuf->ops->unmap(attach, shared_buf);
+}
+
+/*
+ * Get the sg_table for an attachment. For legacy exporters this is returned
+ * directly from the map_dma_buf() callback. Modern exporters return a
+ * dma_shared_buf, so the dma-shared-buf API must be used to obtain the
+ * sg_table in those cases.
+ */
+static struct sg_table *
+dma_buf_map_sg_table(struct dma_buf_attachment *attach,
+		     enum dma_data_direction dir)
+{
+	unsigned int types = DMA_SHARED_BUF_SGT;
+	struct dma_shared_buf *shared_buf;
+
+	if (attach->dmabuf->ops->map_dma_buf)
+		return attach->dmabuf->ops->map_dma_buf(attach, dir);
+
+	if (attach->peer2peer)
+		types |= DMA_SHARED_BUF_P2P_SGT;
+
+	shared_buf = __dma_buf_map_shared_buf(attach, types, dir);
+	if (IS_ERR(shared_buf))
+		return ERR_CAST(shared_buf);
+	return dma_shared_buf_sgt(shared_buf);
+}
+
+static void dma_buf_unmap_sg_table(struct dma_buf_attachment *attach,
+				   struct sg_table *sg_table,
+				   enum dma_data_direction dir)
+{
+	if (attach->dmabuf->ops->unmap_dma_buf) {
+		attach->dmabuf->ops->unmap_dma_buf(attach, sg_table, dir);
+		return;
+	}
+
+	__dma_buf_unmap_shared_buf(attach, dma_shared_buf_from_sgt(sg_table));
+}
+
 static inline bool
 dma_buf_attachment_is_dynamic(struct dma_buf_attachment *attach)
 {
@@ -1038,6 +1113,8 @@ static long dma_buf_map_wait(struct dma_buf_attachment *attach)
  *     - &dma_buf_ops.unpin()
  *     - &dma_buf_ops.map_dma_buf()
  *     - &dma_buf_ops.unmap_dma_buf()
+ *     - &dma_buf_ops.map()
+ *     - &dma_buf_ops.unmap()
  *     - &dma_buf_ops.vmap()
  *     - &dma_buf_ops.vunmap()
  *
@@ -1243,7 +1320,7 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 	if (ret)
 		return ERR_PTR(ret);
 
-	sg_table = attach->dmabuf->ops->map_dma_buf(attach, direction);
+	sg_table = dma_buf_map_sg_table(attach, direction);
 	if (!sg_table)
 		sg_table = ERR_PTR(-ENOMEM);
 	if (IS_ERR(sg_table))
@@ -1276,7 +1353,7 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 	return sg_table;
 
 error_unmap:
-	attach->dmabuf->ops->unmap_dma_buf(attach, sg_table, direction);
+	dma_buf_unmap_sg_table(attach, sg_table, direction);
 	sg_table = ERR_PTR(ret);
 
 error_unpin:
@@ -1335,7 +1412,7 @@ void dma_buf_unmap_sgt(struct dma_buf_attachment *attach,
 	dma_resv_assert_held(attach->dmabuf->resv);
 
 	dma_buf_unwrap_sg_table(&sg_table);
-	attach->dmabuf->ops->unmap_dma_buf(attach, sg_table, direction);
+	dma_buf_unmap_sg_table(attach, sg_table, direction);
 	dma_buf_map_unpin(attach);
 }
 EXPORT_SYMBOL_NS_GPL(dma_buf_unmap_sgt, "DMA_BUF");
diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index b138b77212c9..2e26d2432c5e 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -19,6 +19,7 @@
 #include <linux/scatterlist.h>
 #include <linux/list.h>
 #include <linux/dma-mapping.h>
+#include <linux/dma-shared-buf.h>
 #include <linux/fs.h>
 #include <linux/dma-fence.h>
 #include <linux/wait.h>
@@ -117,8 +118,9 @@ struct dma_buf_ops {
 	 * @map_dma_buf:
 	 *
 	 * This is called by dma_buf_map_sgt() and is used to map a
-	 * shared &dma_buf into device address space, and it is mandatory. It
-	 * can only be called if @attach has been called successfully.
+	 * shared &dma_buf into device address space. It can only be called if
+	 * @attach has been called successfully. Exporters must provide either
+	 * this and @unmap_dma_buf or @map and @unmap.
 	 *
 	 * This call may sleep, e.g. when the backing storage first needs to be
 	 * allocated, or moved to a location suitable for all currently attached
@@ -174,7 +176,8 @@ struct dma_buf_ops {
 	 * @unmap_dma_buf:
 	 *
 	 * This is called by dma_buf_unmap_sgt() and should unmap and
-	 * release the &sg_table allocated in @map_dma_buf, and it is mandatory.
+	 * release the &sg_table allocated in @map_dma_buf. It must be provided
+	 * if @map_dma_buf is.
 	 * For static dma_buf handling this might also unpin the backing
 	 * storage if this is the last mapping of the DMA buffer.
 	 */
@@ -182,6 +185,36 @@ struct dma_buf_ops {
 			      struct sg_table *,
 			      enum dma_data_direction);
 
+	/**
+	 * @map:
+	 *
+	 * The replacement for @map_dma_buf, used by exporters that map with
+	 * the dma-shared-buf API instead of building an sg_table. Called for
+	 * both legacy importers which need an sg_table and importers which
+	 * use the dma-shared-buf API.
+	 *
+	 * @types is a mask of enum dma_shared_buf_type describing which types
+	 * the importer accepts. The exporter maps one of them by passing the
+	 * physical ranges of the buffer to the helper for that type, eg.
+	 * dma_shared_buf_map_dma_list() for a DMA_SHARED_BUF_DMA_LIST, or to
+	 * dma_shared_buf_map() to choose between several types.
+	 *
+	 * Returns the mapping returned by the helper, -EOPNOTSUPP if the
+	 * exporter can't map any of @types or another ERR_PTR on error.
+	 */
+	struct dma_shared_buf *(*map)(struct dma_buf_attachment *attach,
+				      unsigned int types,
+				      enum dma_data_direction dir);
+
+	/**
+	 * @unmap:
+	 *
+	 * Called to unmap a mapping returned by @map. The exporter unmaps and
+	 * frees it with dma_shared_buf_unmap().
+	 */
+	void (*unmap)(struct dma_buf_attachment *attach,
+		      struct dma_shared_buf *shared_buf);
+
 	/* TODO: Add try_map_dma_buf version, to return immed with -EBUSY
 	 * if the call would block.
 	 */

-- 
2.54.0

