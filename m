Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977961;
	b=O97A5sYRclAIkhjr1yk/Th/TWFxBwTM4GBFs2Gq5H4V4tP8jl5FDS8rpf99ygv1M/oM/
	 nEblGGTMPKumSTrEffIB7+jCSpmVZTn3tiK/nD9Exm5+4ooKmQ7NZ90XZ+RBJgrHcLDls
	 GTgmjbLAZW9sPRfrzZQwPnxv8PPsaIv3XNglmfuljfWF4QBvyH/5wPn+v6gXaVWTBB2yw
	 9KuC9QnYTAXknFmas/3M2gvm7f9oIFnbys5LIY6MLa1/4gBqdC6OOsUemSJTBvyinJaw+
	 7krXzy26lBayRxeJNmUKnfgqeHMvftUijOa/ULRklrfhqWbP2z9DbS2lv0IgIk2gu0w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977961;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:Subject:Date:
	 Message-Id:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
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
	bh=qbpWgDRQOcHH81bWmc9fvaUFNtlw/7O/+/z82esFPdA=;
	b=ehsPklS9rXDMMqFyzZrQmrCwoYK2e8fEQEyq87nUB+0wUKH15TIkAr2Y79S87M4N4PID
	 +x/1/2xHxcVuldAmGBWOQL5o942Wm38km5rUI2lS8EvGaYeD2QHEaOw/2QBV7RjHLFguJ
	 Js6vSaEnMJmq6BvX3Hz79KejCD8QXsOJLhPjOLRqyR4z72atPg7cotiF0clpzgpzj4v/g
	 1Pa/igg2fOghuxUlRfEWjcp6Cs0cHPxWLI8+2SsrjOvXDhwOfEAOmhk8WFLkNmLY6PsgG
	 pNgwK1QzlHT2LO/0JpATf5eX8YF49SMgAe5D6HGpP2VyZ63sye5860v5ujlKkbZidSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nkUyumaz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.56
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010056.outbound.protection.outlook.com [52.101.201.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78C2606A329;
	Fri, 11 Dec 2026 08:32:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A78C2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nkUyumaz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m+Q2b1WWa+HJIiMArCwzXEA39x6O/XK5dYtakDeTuEu0wvNMKYY3pS3M1kh8++8q6DTqOmAcmG4qzS+jRMTpRoy52wQBleRlXn5YKmlHYPUNELTdHazIZgkG/OwKSRDxjWMSlunpflr/RAWHIVqoK4fGH+IrEJDnc9tThfizGSj7tmqhkXUeImsMWTvQRYmIBKhWON257hq5ltgXNKNK84h3OuHlpHDygw3wjSMoHI4GlEdhbjCshatym2q4ncHQ5ha/IWUyS0XtMY3sY2yBtEyRRPtVOwhNE0DVQ4Q7MQXEHMQ4rZOUOhhy+U69hNHqRvZoq9Wv1X2OOEhnwTeCuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qbpWgDRQOcHH81bWmc9fvaUFNtlw/7O/+/z82esFPdA=;
 b=puXZeoRUyb8GQzQka2mIiUCfr4cBY4jQjWdrW53JbuQPtf2qOwkbWYW3GdnMO+svCEdrmqYtxpOEjHZfx/ePJVG7upZkG7K9QaEd33Ajuc/ULypaXnzxIpWDLYIbaZwoBJ99rQ+BoRHoBFCsAa5dMcG6CgVbwyVhUsbWq8KCBxeXc6pU/1flIecgpOiZMZc6hrSnfFUdAS425Ka2p58RpQsS/0nohKOlrkQ0CjEjnPP+jpk5E0zYgU1EjnIw4tkgYhrUR3T1+q87MHSCpI//kH/rnkm72AYqwj6TFZ6LwvtTe1+WdT2beLGejhZ3h1yH/fSu7DdFbfwqvUJGn/0bMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qbpWgDRQOcHH81bWmc9fvaUFNtlw/7O/+/z82esFPdA=;
 b=nkUyumazVHiHgvLCBFWERwUT2f4yUc4kpHLEjwKpU0NeGn1/Rqmr+Ldwc18OrQnVDBW3owBhKP8Sl2F6/GOd1Lwal2pHnC8tIHTTyNIh+awF+i1UhB/wvfyZVN9kFU4ph7hgKNU50MD06lvqUkhVUVCtSTw6wBmBwd6q02Jh5aLeETOu1SMlUEedH5EdUAp8kW1gdUANvkkzJHQxIhkERNLEXnXzEdhfVN+EXomqizYzgWxDN6D/3p+0fEghzuJnibabkT3Jb0HP61alffLCEWcDUTw7dn1HXjX6CxFmb6bANRp6zFg7YX21SulCtSMIzG8xtNeXHOFPxkC1f9ElBQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by MN0PR12MB6317.namprd12.prod.outlook.com
 (2603:10b6:208:3c2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 08:32:34 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:32:34 +0000
From: Alistair Popple <apopple@nvidia.com>
Subject: [PATCH 00/17] dma-buf: Introduce dma_shared_buf and dma_addr_list
 to replace sg_table
Date: Fri, 11 Dec 2026 19:31:56 +1100
Message-Id: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAPy0G2sC/yXMUQqDMBCE4avIPjfQRKrQq0iRmEx0C1XJGhHEu
 zfq23wP8+8kiAyhd7FTxMrC05ihHwW5wY49FPtsMk9TaaO18j/bpdDKYCN8m6cqqzK8nEGoLSj
 /5ojA29VsPrcldV+45QzRcfwBoEC9NXUAAAA=
X-Change-ID: 20261211-dmabuf_shared_buf-363f5c2ef7ae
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=8978;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=nyDYYn1Fw8arKB2dPXvXIhqccn8b8lxVIOz1yHu4uhI=;
 b=FWftuzbyRGo6BYysa0iX4aHbyRnXNRmivuxTb5jdqKB+cghjiI1EXykzOoFe2G/y6GJeD7cBi
 Cw3CEDrblNRApO0m4X1IUWQAv9JwPjIWOcnekaowezgFGmQ4CRFz0bH
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY8PR01CA0030.ausprd01.prod.outlook.com
 (2603:10c6:10:29c::18) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 85f69e26-f38b-4d13-2e97-08df57614e3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|261102130727099003|11063799006|6133799003|261009223327099003|261009223027099003|261009221227099003|261009220027099003|261009221727099003|261026140227099003|18002099003|261026121527099003|56012099006|921020|261022075727099003|261102123227099003|261022105027099003|10067099003|261021123027099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	oRz2xeWF1ga1NQobXWs58/u03IvHkUDQM/G4qvUoNqWVd34xtmyKkTkEUgovIPWRw29sBSadCe8IabT2AuP3c61BkFkcots/QpzQBVUBd9VhOyBEPxiDsiEYsrbYoCtEOnoYkunF0Hkj9fVNe8nOUiWB3K7FPRZjeLEDe8wFhD1ltYYKSXQGYSkbp/lcw3PAX+cLSZYnSVdzNiSZvvWF7Gn1EcNjpz+XXORI7Tnr6W+X4i3q+pnK/AmRd1s3l6MCppq6jW1vs/mfb2IXHkwCTt6K+G+5PJIVQNxK5498ohho3NwCnHlJ/eQ8uq7w0vj0nepYoSLgu+iflHYq7sQn23fuzu/980+wmmU1TNXHrJ/S6ltrxWPUIKuwtCLgYoeJ54eNNDMfokVLnLmA66B6O9WK5y+4qzVy4FClDSnKnxLVxD7fZuBCdAs4a6mcqtoME9NUJfHI1kMOznyV2ic0XZmwfyjrmXCBgD+aenhEtMjPLbKY/DA4bqkG4pHVLCEr9mhBk5gKqBlhn74XHV/oTaFy+aPUH7C4j1jwWTe7iJhErvYsCrTRkLrQFmnlbPP98+SEE+dWFU9RNbNcL4pvUa7CTyf78wC9VWgeJdcubyjomJaVNWeMoaXoBvDNz1Jye11oR60D86iCs5774qqNnee1D4DJezyvPtE33Wk0asIaW+FzUUmjRMcgposYzvGzpMRQXeUz3BpjQmiET8Qs3g==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(261102130727099003)(11063799006)(6133799003)(261009223327099003)(261009223027099003)(261009221227099003)(261009220027099003)(261009221727099003)(261026140227099003)(18002099003)(261026121527099003)(56012099006)(921020)(261022075727099003)(261102123227099003)(261022105027099003)(10067099003)(261021123027099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RHBWbWwvZ1N4TU5HTXpLeElwZjd0eks0Z0FiTThkTXVrazlMUzlaZ2ZtbWE2?=
 =?utf-8?B?dDVDaXo4cXRKS0VFd0RkMHlxQ1FFODl0eFQzNjU4blo2WXZxb3UzU1NBOUVu?=
 =?utf-8?B?anMycytWTyt3YjRLTkJWaE01SWtVSVlGSFF5blV6dlBFZXhFdUVPLzJjZHJE?=
 =?utf-8?B?VGhSem44N3NRMUozMDFuaDBQRENDc1o4bksxM29KNkJTM1YwS3F0QXJPaXYr?=
 =?utf-8?B?czdYRTBVU1NUNHhEK25EV09ZdGs2RC9zckVTZHQzNkFPa3FxL0VwYy9IT0dy?=
 =?utf-8?B?bm5JOGc3YWFqS05DaklVaURMK0NiQVI2OS90RyszM3p4bER4aDgrMHIxSjV6?=
 =?utf-8?B?T09UOFZvbXU1WmtYanFhR2lVZjMzSjFrMUp1L1JEdjloWkZjbGc1NWwwSUFw?=
 =?utf-8?B?bnNzb3ZtMFVEeGJTSVpGQUZRTkdTM0ZHS3Bmd3gxck9KdVZRcWFMWHZiU1N4?=
 =?utf-8?B?LzVZZ3hNYnh5ejZmZHNZdHRFbkJFR0NWcXdxN2hwd2NqdTloa2NkOWhUdm43?=
 =?utf-8?B?c1d0TUNwWDFyS0VZQ0tBaGdUM1JuVHlNNWsvZXI1OHB4K1NuYUJrUERxV2Rr?=
 =?utf-8?B?MWNpZUtpRzFyL1YyQWpzRTd4ZVRvaDBmSGhWRUVPZC90dUFzWGV1UzJidi9U?=
 =?utf-8?B?MmNLMUkrajVKeFIvVTY5Wkt3YjJQeS8wdjE0dk5uT2d6VDNGOHUycTFDTE5n?=
 =?utf-8?B?MERYblJOUmcrQ1NZRFpNZUpFMzZwMCtJQVdkeGpuYkkydm5aZTF1VGpzbnIz?=
 =?utf-8?B?QVVtYzFqSnM4bk9uYWpvVyttMEtMbHZuREIrUXFtSXRaT3Exd3IydlJNc3Vj?=
 =?utf-8?B?eHlrZ0RuMWJyTWhkeTQ5aGwwZTJwSnBRdTlqTWoxTDRTY1FHYWZ2dktZc3dw?=
 =?utf-8?B?RXYxZmhsUXlDTzllQ1VpZnd5QmFwTTVGOUdKcWkzeVZEYzlsOGtvQ1lCcjl6?=
 =?utf-8?B?WG9FWk0wWWJhc1o0VERyRUd3ZC9jc2djODhjR1FoMWZOTmgrTm1wTURvVDNZ?=
 =?utf-8?B?MVZ6WnJDbzlsRUZySXg2dlRubHFJU3JRUDVYUzVxeVVYcGxyM3NQR3lSOHNB?=
 =?utf-8?B?cE9HNXNqVkJ6RWpObWo2Y2YvMjNCUUtMOVZCME1Ja2c0K2x3SHJlYjN5WmF3?=
 =?utf-8?B?QUpyNlljTzFDSmF3S3BsOVJQdE9jdmR5M3JucVVpY0FkVFVCM2tEWXdnU1l2?=
 =?utf-8?B?cW9oM084Z1NJbUlnU1JaSzduYlpNc2hIOXg4Qi8zUklXdFZzMi96SGdhVnNs?=
 =?utf-8?B?MUUwMytMdWNZK1Zoak5ZQm56SnlrK1hBalBob1dWbGdJdHVQenMwbEEwZTEx?=
 =?utf-8?B?UUZZQnhhc1ZXNC9GSStMNE0vNWpqcFYwaVdvU1JSci9sSUhXRkZudE5maFBC?=
 =?utf-8?B?ZXpBUTRWdXlFQlBiQjdIdmZSL2FpYTY5clFGOExKU3oxMkpSYm8xZXlpek9D?=
 =?utf-8?B?RVlBamVQZzhXOC9jNFM0em1nZUc1K3U5VFRhdnJnUkNFZUtPN2tQVHJMZFZK?=
 =?utf-8?B?RlFoOWJoUm8ySkNFYlZoU2s1bGxEUTJUajZQWW16Y1FnTVprQitTY3dDYkpt?=
 =?utf-8?B?WWhZMVlrNDVTeklLeGlWazFqM01rSTVPVzNENzI2WW5NRDRtMWVMMG5KRita?=
 =?utf-8?B?N0loZXZUWU9xeU02Vkw1VEwwU0NEVjE4RSsxaEtUV2drK0lXQ1BLNnY1MEdy?=
 =?utf-8?B?TTN2UzAxUkJPcUYvcTdPS2p5dW5KenNoVTV5Z2dqNitlakNIMFBxUm82SVlj?=
 =?utf-8?B?RExQc0I0dDMzYXpncG1QS1ovRzVVTmQwRklKdnlMVGcwdXAyQUROZktwUUs1?=
 =?utf-8?B?aHYySjJpTmJBL0VSeTFYQW1uMHN2TDN5aVExWnV2ME94SHBEcjdqdXNtLzk3?=
 =?utf-8?B?OWtFQWppb0U4SWc1Y2QvR3lZZjJkbUZXQjlHK2JwNHdOejNBZTZsMWlqZVRI?=
 =?utf-8?B?RjA5QlhGWFh6eTBvS0h0Qjh5YkxGd0RYVHBpa2l6T0p2MTA0ay9BT2Mrdlo5?=
 =?utf-8?B?ZVhtQWU5akNMQ3NrL1JtdWdXeld3Yk1uWTJuZTRlWmQxamt6bGRjNE4rVHRO?=
 =?utf-8?B?QnJHWHdLamxseWxsK3pqRW5Gci9IQXZyWWtHOGFRMy83NnhQSWlXQ2tZZjIv?=
 =?utf-8?B?NEFnbDZ0dnMzblVJVk56bThSVXBBRkh2dmtFV3c0WjNXVGlDRXFsdDlYaHhy?=
 =?utf-8?B?UE8yR1lKaDE1LzkxNGNuVHpac0FxZ3ZRNW04ZnozRk5BTnA5ZCtLbGhod3JL?=
 =?utf-8?B?WEZ3Q1g2VG1rWkl2VkQ4dVB4YU14UERIbUh5cmtremhseG9jSGlEWTA5RUVM?=
 =?utf-8?B?eW85VVNHY2RDNlFQeHZjZzJhSzVHQ3VKWFBwaDJmMU5uc28yQ29VQT09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85f69e26-f38b-4d13-2e97-08df57614e3c
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:32:34.6811
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: OEOgm5PuXa3imqD/vaIk+YxZBpo6vuxvpEyPRb1rNpUroYpetej6vJyxgVNSv68BEkHkFZpA4PZZT6Legot9sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6317

This series is a continuation and rework of the DMA-buf mapping types
series based on feedback from the DMA-buf maintainers.

It aims to allow removing sg_table usage from dma-buf whilst also
removing the private interconnect hack in iommufd. This also allows
iommufd to map other dma-bufs. The aim of this initial version is to
gather further feedback on the design direction.

It is a simplification of the dma mapping types series [1]. Instead of
trying to solve both the data-type and buffer placement problem in a
single series it focusses on the data-types and the usage model for
those. Buffer placement can be dealt with at a later time.

The Intel Xe driver is converted to the new interfaces as an example of
how an importer and exporter can be converted to not use sg_table. Other
exporters are converted as well.

The basic flow of the patches is:

1) Introduce struct dma_shared_buf, an opaque object holding a buffer
   as mapped for one importer. The exporter allocates, maps and frees it
   using the dma-shared-buf API. The shared buffer object is opaque to
   both exporter and importer to ensure neither can access the private
   fields of the other.

2) Introduce the types of mapping an importer can accept as a bitmask.

3) Add dma-shared-buf mapping API for exporters to map each type from
   a list of physical locations including a P2PDMA provider if they are
   PCIe MMIO. Also adds a generic dma_shared_buf_map() helper to create
   mappings which exporters can choose to use for most common cases.

4) Add two new dma_buf_ops - map() and unmap() - which exporters
   implement using the dma_shared_buf API instead of returning an
   sg_table. dma_buf_map_sgt() also works with these so unconverted
   importers continue to function with converted exporters.

5) Add functions dma_buf_map_shared_buf() and dma_buf_unmap_shared_buf()
   that converted/new importers use to obtain the dma_shared_buf.
   Addresses to program into HW are read with the dma-shared-buf API for
   the type they were given.

6) Convert some exporters (vfio/pci, RDMA/uverbs and Xe) to map with
   the dma-shared-buf helpers instead of sg_tables.

7) Let iommufd import through dma_buf_map_shared_buf() like any other
   importer and remove the private vfio interface.

8) Convert an importer (Intel Xe) to map a dma_addr_list as an example.

Once all the exporter and importer conversions are done this would
permit the removal of sg_table from dma-buf entirely.

This series deals with isolating importer and exporter data-types
from each other. It also doesn't change the overall flow of DMA-buf -
exporters still create the mappings on behalf of importers and do the
unmap which was a requirement from Christian König and Dave Airlie. It
also doesn't add any kind of middle-layer, instead adding a low-level
API in the form of dma-shared-buf which exporters can call to create
mappings and unmap.

[1] - https://lore.kernel.org/dri-devel/20261120-dma_mapping_type_v4-v3-0-c0183a409bdf@nvidia.com/

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
Changes since RFC:
- struct dma_shared_buf is now the opaque object shared between importer
  and exporter instead of a container for the exporter's physical
  ranges, which are passed to the helpers as arguments.
- Exporters call the mapping helpers directly from map()/unmap() and
  return the mapped dma_shared_buf, rather than returning physical
  ranges for the core to map.
- Importers pass a bitmask of the types they accept to a single
  dma_buf_map_shared_buf() and read the result with a helper for the
  type they were given.
- No implicit conversion between sg_table and dma_addr_list.
- PCIe P2P split into its own types.
- iommufd goes through the same path as every other importer.
- Added dma_shared_buf_map() to pick a type for exporters.
- Use the existing struct dma_vec, moved to linux/types.h, for the
  ranges of a dma_addr_list instead of adding struct dma_addr_range
  (Robin).
- Only set DMA_ATTR_MMIO for P2P mappings which go through the host
  bridge (Leon).
- Keep nr_ranges and bus_addr together in struct dma_addr_list to reduce
  holes (Geert).
- Fix an overflow on 32-bit when calculating the number of sg_table
  entries (Sashiko).
- Link to RFC: https://patch.msgid.link/20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com

---
Alistair Popple (16):
      types: Move struct dma_vec to linux/types.h
      dma-shared-buf: Add struct dma_shared_buf
      dma-shared-buf: Add dma_shared_buf_map_sgt()
      dma-shared-buf: Add dma_shared_buf_ranges_from_pages()
      dma-shared-buf: Add dma_shared_buf_map_iommufd()
      dma-shared-buf: Add dma_shared_buf_map()
      dma-buf: Factor out the pin and fence wait around the exporter's map
      dma-buf: Allow exporters to map with the dma_shared_buf helpers
      dma-buf: Add dma_buf_map_shared_buf() for importers
      vfio/pci: Map with the dma_shared_buf helpers
      RDMA/uverbs: Map with the dma_shared_buf helpers
      dma-buf: Remove dma_buf_phys_vec_to_sgt() and dma_buf_free_sgt()
      iommufd: Map DMA-bufs with dma_buf_map_shared_buf()
      vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()
      drm/xe/dma-buf: Map with the dma_shared_buf helpers
      drm/xe: Import DMA-bufs as a DMA address list

Jason Gunthorpe (1):
      treewide: Rename dma_buf_(un)map_attachment() to dma_buf_(un)map_sgt()

 MAINTAINERS                                        |  11 +
 drivers/accel/amdxdna/amdxdna_gem.c                |   6 +-
 drivers/accel/ivpu/ivpu_gem.c                      |   6 +-
 drivers/accel/qaic/qaic_data.c                     |   6 +-
 drivers/dma-buf/Makefile                           |   3 +-
 drivers/dma-buf/dma-buf-mapping.c                  | 261 --------
 drivers/dma-buf/dma-buf.c                          | 329 ++++++++--
 drivers/dma-buf/dma-shared-buf-priv.h              |  16 +
 drivers/dma-buf/dma-shared-buf.c                   | 725 +++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c            |   4 +-
 drivers/gpu/drm/armada/armada_gem.c                |  16 +-
 drivers/gpu/drm/drm_prime.c                        |   6 +-
 drivers/gpu/drm/i915/gem/i915_gem_dmabuf.c         |   8 +-
 drivers/gpu/drm/i915/gem/i915_gem_object.c         |   2 +-
 .../gpu/drm/i915/gem/selftests/i915_gem_dmabuf.c   |   4 +-
 drivers/gpu/drm/omapdrm/omap_gem_dmabuf.c          |   4 +-
 drivers/gpu/drm/tegra/gem.c                        |  14 +-
 drivers/gpu/drm/virtio/virtgpu_prime.c             |   8 +-
 drivers/gpu/drm/xe/xe_bo.c                         |  90 ++-
 drivers/gpu/drm/xe/xe_bo_types.h                   |  14 +
 drivers/gpu/drm/xe/xe_dma_buf.c                    |  91 +--
 drivers/gpu/drm/xe/xe_ggtt.c                       |   2 +-
 drivers/gpu/drm/xe/xe_pt.c                         |   4 +-
 drivers/gpu/drm/xe/xe_res_cursor.h                 |  78 +++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c               | 115 ++--
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h               |  13 +-
 drivers/gpu/drm/xe/xe_vram.c                       |  21 +
 drivers/gpu/drm/xe/xe_vram.h                       |   2 +
 drivers/iio/industrialio-buffer.c                  |   6 +-
 drivers/infiniband/core/umem_dmabuf.c              |   8 +-
 drivers/infiniband/core/uverbs_std_types_dmabuf.c  |  35 +-
 drivers/iommu/iommufd/io_pagetable.h               |   9 +-
 drivers/iommu/iommufd/iommufd_private.h            |   8 -
 drivers/iommu/iommufd/pages.c                      | 256 ++++----
 drivers/iommu/iommufd/selftest.c                   |  63 +-
 drivers/media/common/videobuf2/videobuf2-core.c    |   2 +-
 .../media/common/videobuf2/videobuf2-dma-contig.c  |   8 +-
 drivers/media/common/videobuf2/videobuf2-dma-sg.c  |   4 +-
 .../media/platform/nvidia/tegra-vde/dmabuf-cache.c |   6 +-
 drivers/misc/fastrpc.c                             |   6 +-
 drivers/nvme/host/pci-dmabuf.c                     |   6 +-
 drivers/usb/gadget/function/f_fs.c                 |   4 +-
 drivers/vfio/pci/vfio_pci_dmabuf.c                 |  68 +-
 drivers/xen/gntdev-dmabuf.c                        |   8 +-
 include/linux/dma-buf-mapping.h                    |  17 -
 include/linux/dma-buf.h                            |  71 +-
 include/linux/dma-shared-buf.h                     | 139 ++++
 include/linux/dmaengine.h                          |  10 -
 include/linux/types.h                              |  10 +
 include/linux/vfio_pci_core.h                      |   3 -
 io_uring/zcrx.c                                    |   6 +-
 net/core/devmem.c                                  |   8 +-
 52 files changed, 1796 insertions(+), 824 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261211-dmabuf_shared_buf-363f5c2ef7ae

Best regards,
--  
Alistair Popple <apopple@nvidia.com>

