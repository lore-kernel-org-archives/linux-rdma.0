Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978057;
	b=LbqnHg0+F2YfknQj1NDVDOKz+Vqux2WBg2EiWxNOcK7wTlcrU3ZuML4SKyK/GfrS2uHw
	 6IYbXafE42jwHbz/4mPAU0z4L3eDgCJHTw/t4plUyPWazqGN2kUjN/gTJ5Wo14hLScHse
	 e/z70qz1b5SiWrv6B/m/cfnKEGizPf80jLUQngImki+8eZdiH/zQnjoqnxUq+mSrHxLc5
	 mFAJGzIqKMzsIR0aFJCaXYL/V1vnIUWaDnbf5bGvTfTjtPj4gtTJGoqzq3cX/uWho2TQT
	 bLIi6FAtaKsVHZBavWO/6p++V4T5ys43JUhUy1KwH8dEqvuh7nRx4x91ny9QRvOf/6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978057;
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
	bh=nxM+8wTNyXsut4whekIbxlopT1GJl5I2cmy9kXEZj6g=;
	b=UJLVZZYET7lkUOWKKcP9rqRfsCApFkKAFBekDY68rIB3obVXxpiwGk3rEwsTaxqAhu36
	 5H6VKCw8i4me4QTF3Fdue+tj0kLwyk+AlugOADvH/0TTyQyU6UP6xL0wN7QHJBZ9Kmp0f
	 nTU5nyfLahVyvti7PGTK6qBiyxLBaPwyTDUDJFFWfNfPIreDP+RFcFrjO6Ghky1jRC85o
	 mHP/Cx7c4jDQDnTE6zpPKAy1z802Kp/ev8w1k3c2B7OZwU8npMrCmLMsZjoy/vBKN23bZ
	 4futftventRRIsLvTn1tIURVYKpM3RDOXEMVTjuBNDF2lIS6WxnaOZluQyhEGzhsvGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fG0adt56;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.28
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010028.outbound.protection.outlook.com [52.101.46.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6C660A2611;
	Fri, 11 Dec 2026 08:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF6C660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fG0adt56
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Pe+eZf80ytOyo2i0OQihqrrN3hsZkpPpcsnUiFmrNjJnLcUlDJElqn3SUn3vIkIVVd9+KeqJqq4Vn0pbK/KoV3CqL5NPkmUNIgjf6U0JXtb9ukxtf1uDHtWfZhJFtBEbuRcn98mNjH8G2hmhbk3kXMT041VYG3LVpIvdfofh1XmD+JkZkuyHGKmTcE6lu2DSevf5Ty/0lHtCFi9IUkQB2xucpyuLkUzlOqPk9ipumW9/PQKGyxphoMGGMRho7lIbvFngUdz9Zq7MTsfisH19x/L6YmIsZSV341k1vp/WqQhs0nPtCqDxVTVunJBJz4xpQtxtOvwyXo36K0fESk86sw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nxM+8wTNyXsut4whekIbxlopT1GJl5I2cmy9kXEZj6g=;
 b=u7qMglXTwxdTeycyFZ0NLEKJu3QXNA6aXLCGTp+p0ql0wITB1N29sKLdkm6O/+ip5eRlBAcj3RKplRX603DczOTFFtFCeOTKtkaONvBhphdXuSs4dSJpIsgX2Z3Xlg8Id+FDYRUKmROqPFHDc1qYkxUyuKOkRuK0vh/8A+6COGufc8GjfZ9V97EAuF3tARxMrPN0VWvQtEMb32EpTtiSRJwKH31TKj71mcNjFhbsauQ8Va3XYD2NGZGioIGZJ8cR6UHpac5kga2pHXYlqXlcB5n86iEkL3WDLoJIY/uaW5PE1iEuf/D1dbtnVwVgcyl98E2w5PudL0vxkPQGZY0M5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nxM+8wTNyXsut4whekIbxlopT1GJl5I2cmy9kXEZj6g=;
 b=fG0adt561k8Xa2+J8NebxeTcDLVMDqpQpB7DQj8xDPx9rL8WmFGGBsGokE+bxEWo2lT+6KoK0V97Va3EA9Prn1gQv/+Ri0qRW5OH/GoCbtp/iZWiXhBvJKK2CKZDZmsxns403K/Pzrk+0wUY1T5HXsoUOn3u3b9/cy5c9VxsvFQA3S4RfPuYWGO98glPXQywHgjvt82YmBoKSIjW4mDlEF/b2Y3D3JPilu/cuSMteGonGeZ3a2ZZg1ZX7B2ye5XKVGxok3hPhYIfJozsJAKeIzLR6yRsEJ3buZkkaOH6oLUMKcGkzcCyYqllwKxi1WctwNSViSonB+KZG6dBgacFOg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by DS7PR12MB6357.namprd12.prod.outlook.com
 (2603:10b6:8:96::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 08:34:00 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:34:00 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:12 +1100
Subject: [PATCH 16/17] drm/xe/dma-buf: Map with the dma_shared_buf helpers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-16-7bb2331c1de5@nvidia.com>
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
 Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=14361;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=KGZxXD5TalIamQXfMn5/NAIuVdjdxh3KCUdT02RbPP4=;
 b=Paea3Eukm5xk3HauvKK4mElsdoPV6yH4fXdLxFQ7W9YfcPWCSflVUAYCk1pPFb8kKF0q9XRFD
 ZCgQHK86mMuCVHBFM3sMkA3JwrulT8gYwh/NE6MiaMCpk0cLXixAVfP
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P282CA0062.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:203::12) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|DS7PR12MB6357:EE_
X-MS-Office365-Filtering-Correlation-Id: bbd6e495-92fb-4db8-50ae-08df57618117
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|5023799004|11063799006|261009223027099003|921020|22082099003|18002099003|56012099006|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261102130727099003|261028144727099003|261022105027099003|261022075727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	IhPcy2hDjDRJ19MPEYf7rfxcLv1WTeG25q9DS+Jht+75CFEYPTeHu4DADe1Pn4zlZte1a1pKCzNbaHk9sRLicKJAvI+JcS2jC6lbFIFKBkNtg546UfGEBmAEVwvNHQPFT7Ncbdd14GN1Q6kTEtuqAGCUUv8BlQida2XD3AoiR1vYvrQmMZ1LIzL9z3Fu7TJS9nM6ASZ1r/+Zn7oC9W5gHvoyQOxLRW07VXA2fKg2d7FM+oxS+6OzbeKbbz3v1eO/9FI69eYiqHd9EEce89f/F3zqQuKgxUE7EjySFRas7KNPlg5ikcaDvkITTDi3AuEQgeB+HENEX7oHRDdD1h1C3sE6qXb0oqgoCRpwBRZMq8cillFlQlEEfYfsCw56Ra2XHUIAt+6xyNc4i3RILe6txxI0aHPtq1YSZhGo+IYyveNmGFaDtHZYBr/d2YWifUSKtqWg74N44oJfhiZOwkjFlnj0A77rCmQgKbcDyJNgfy1SsvvDig0gBB+E4ee+lbWtiYlLwrpCpYY3vyaYhnGB5GqU7flD56/7ToXTgXDpgygFrUGSChHH9Pw89mzVADM5mZLSC8kwAP9iwgfICLJoPCmVhzNj8z7dsPIsys3PRZnvQ31FF67pwA2xM6WbYiFG5E3kATTDg81iUJyCxfskzAXOSODKD79cfw546XsrRJvT57aJYkUiEbL1/4NrUCP7Hc10A7e0FOn238lH4M3H6A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(5023799004)(11063799006)(261009223027099003)(921020)(22082099003)(18002099003)(56012099006)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RlRTVWg0QlZXbzZ5UXB4R3d4M2hPWXdLWVgvSXQyY3RzK01HSnZvWC9ZVXFB?=
 =?utf-8?B?TUNxdW1FTk9qaHlrY1drajE5OTBudWxaTmNhM0Q2cXRuKzVJV2thSWQ3bmNt?=
 =?utf-8?B?UWZqUDUrbm5nTEdNMEszaWZITWI4Ri9SSkxwYWt4UG44eUlHYmVLcnFIMHhN?=
 =?utf-8?B?ejRReE1EdnplZHFkdWNsVHhvV1B3MU54eU8zRXhHOWlaNVU1dXZGWUZwRkRV?=
 =?utf-8?B?UkRpdy9jdTErbG5pbWhSWGxKV3pUSzR5MGpmSkpJWFRhOTZnOTdXNTJhc3pn?=
 =?utf-8?B?eHd5ZUxZZHV0ZUJJYlArcVRMYVpoazNJL3JBSmhQWGpPcGlMRzRGeEJqaE01?=
 =?utf-8?B?ay9yK09xUWR2bEg2ODJkLzlFZTlmaGRyY0dWS0ZpQjR5bHk3b3lCM1NTcXNH?=
 =?utf-8?B?UkNUYkVCVWVNck5zRFZ5UjFEaWNVdDdlak5PMmhOY3gxREo4T3dwR3JQRXpn?=
 =?utf-8?B?d2RZcXFzY002VlZnYzhwQnp3ek9QaGlBTHo0VERTTEJyemRnbllOeGM4aHhi?=
 =?utf-8?B?UGdpamlDeHZPODVRcko0Rm9YTS9ROWNsQUZxNWEwRU56VjZXd0o0OXN4cTlZ?=
 =?utf-8?B?Zm1Weks5VWZHczQwWDQ3NGcxMjh4WDg2UURkOUFQZGRyUDZGYmE0aW0wTkFj?=
 =?utf-8?B?RmdacUJrWlQ1VHVzeHJOM25tM0JUSnVzUXRPY3RmSHBMVlRqbUlOcXVnRldo?=
 =?utf-8?B?K0ZNYlVoK1VXS0VJcFpWaFZMbVRCSjRCeFRXeDBnbXkrWW5IeGNtL0FTOWJn?=
 =?utf-8?B?eXlSM1BRU0tncEZ3anBuU2k0Q09jQ3NYZFhHNFZBaVZYTjFNNSs4VDVDOHRO?=
 =?utf-8?B?dlVCRzVRUS9mOElkV09Sb3RYaUJ6KzBsMTl3NG9jbkdEeUxuNHFkTmlkUHlp?=
 =?utf-8?B?T2dxN1ByMUMyMmVwdlRRWS9Rbi9GMEVlclI0TnZCRjVHc3dlTjN6WE5HL2hr?=
 =?utf-8?B?M2FUdlhPbnM4aWZXdXJXTVQ4eTZqa3dEZ0t0aXhmSEt3TERVd0Z2YW9hRmh0?=
 =?utf-8?B?V3dFZzN6bExVWWFSYVRPY2NhSUlVQVZHQVZTcHNhckJWZEphMmk5QUpQS3Zo?=
 =?utf-8?B?dHF4OURtWGMwZzU3NWtlRjhVL0QyR1RFd1FIZHB2dVNHUkwrTWZFY1J1cnBo?=
 =?utf-8?B?SmFNZ2k1RlJCVzhMdStBYTZ1UExBOWVZWlJGdGFoV1UxdTRWYmdYcGxZa3VO?=
 =?utf-8?B?VnVzODBjdDhzZGtlNi9VOU96cnhVMHNSUmt1ZE50SXNHTW5Gc2RmSzF4N1NV?=
 =?utf-8?B?ZTNiTDZMM2VjcUhiSW5hYjdQdW13L1VzbmZYY1RGQXBWWGRobFpiTU5BMDNO?=
 =?utf-8?B?UG1hTFZMdDdQeDVOK3RWMTRseWtSeEdIQlRXNldXUVpMOGZEYnIvOFpDWk5x?=
 =?utf-8?B?Y05NTGVic3JHL21yclh2Y1NHdUdybXNMNkVMRk0rMnoyZUphMmxmanJTUUF1?=
 =?utf-8?B?VThqYjNiU3c5MVU2UytYcXR1dm43OTBuN0hUSUJqMW1vcDFOUXRtUU9lQmpp?=
 =?utf-8?B?cVF3WWs4WGtka2srajdkd2V6VmFiK2NCcldIZm9BVkt2NUw5ZFBJbnM2alRu?=
 =?utf-8?B?L2hyQnRiWXFZTWhpNHA5QTN2UU9XdUZlcWhtcktSM0xBT29PVC9qTFMxbUI4?=
 =?utf-8?B?aVJuSVFDUURXR0hGSnl3RXJPeUt4aHA2YjVnS09Wb2Fwb21aVUswWlRtNWcx?=
 =?utf-8?B?b01md1lrckhWSVQ2RzNseGVpUlFzQzhnbXNJQ2I1SFdidExVWkJFTFlxVTU2?=
 =?utf-8?B?eG80WHo1cEYrK0FjWnpybVBhOU1zWjM2b25mc0JLS21WNkdtL0hIRWxYait4?=
 =?utf-8?B?T05waGpSOVF4T1dCZWo1NEN1b1RZVzJSTEYwTTZrK0xQZXBKODg1SFFweTlR?=
 =?utf-8?B?TWFETml4SmFJcTBCUUw4RVo4djlra3NwQ3Q5c3AwZ24wUmRwcTkvcGNZTERM?=
 =?utf-8?B?V3N6OFBtTFJrbnFJWTBlTnlRYTJmdVA0ZHNsMkYwd2tiOXRKbHh4ZzU5U0d4?=
 =?utf-8?B?Q1JMYmd1RDg0d0hpckNrRVQ0ZmgxU2pMU25TcWQ2WEFxNktpa0ladmNvWUh4?=
 =?utf-8?B?TXVqdXl5WkNNOG81SnNEQitzWFFyL0lCVFJZT0FkajRFVCtpRnJkYXh3a2t3?=
 =?utf-8?B?YVZ4UzV2SUhnaUE5Uk9SYmhRVWl1a1BhdURGbVZId2lscG1ZcjIvckRsekNP?=
 =?utf-8?B?ZjhCSGtsV3hveExOeGM5WGxCeXQ1T2dHQmVSYld4dmVndGRRT09vR1lUN0Rm?=
 =?utf-8?B?dlF4Y1lWOE1iSnhWbFA3cThpUnVaclRNQ25oQU0xWGQwRmpnU1BWcHJ3VnFh?=
 =?utf-8?B?ZW92TFg4Z05jU25HakFpaXdEeUllcDN4NW9WNWZtL2V6NlJVSmJvZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bbd6e495-92fb-4db8-50ae-08df57618117
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:34:00.0218
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vqi+aQgp7G7eB3goXji2l+E3WxDWrlwYMey0ZJtUhd9UKVuBrX15jZk9oR6NUpNPxRDBntDbWWVudWhQSs6wwA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB6357

Xe DMA maps its DMA-bufs for the importing device itself. A buffer in
system memory has its pages put in an sg_table and mapped with
dma_map_sgtable(). A buffer in VRAM has the address of each of its
blocks in the VRAM BAR mapped with dma_map_resource() and put in an
sg_table without pages. However nothing in either path depends on the
driver other than where the buffer currently is, and the VRAM path
duplicates what the dma-shared-buf code now does for exporters of MMIO.

Instead implement map() and unmap(), work out the physical ranges of the
buffer and pass them to dma_shared_buf_map() along with those of the
importer's types Xe is able to map. The ranges of a buffer in system
memory are built from its pages by dma_shared_buf_ranges_from_pages()
and get mapped as one of the system memory types. A buffer in VRAM is a
list of its blocks with the p2pdma provider of the VRAM BAR, which gets
mapped as one of the P2P types, so call pcim_p2pdma_init() at probe to
have a provider.

The placement is still decided from the attachment when the importer
maps, and importers without allow_peer2peer still have the buffer
migrated to system memory first. That includes iommufd, as its importing
device is not a PCI device and Xe therefore clears peer2peer when it
attaches. So iommufd can only map buffers which are in system memory.
Mapping VRAM for iommufd will be addressed in a future series which
focusses on fixing placement decisions.

This removes open-coding of VRAM mapping, instead using the PCI
peer-to-peer core to correctly map it, and allows iommufd to create
mappings for GPU buffers in system memory.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/gpu/drm/xe/xe_dma_buf.c      |  91 ++++++++++++++++-----------
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 115 ++++++++++++-----------------------
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.h |  13 ++--
 drivers/gpu/drm/xe/xe_vram.c         |  21 +++++++
 drivers/gpu/drm/xe/xe_vram.h         |   2 +
 5 files changed, 120 insertions(+), 122 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 97299ca8f831..9c794e2b2699 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -111,14 +111,20 @@ static void xe_dma_buf_unpin(struct dma_buf_attachment *attach)
 	xe_bo_unpin_external(bo);
 }
 
-static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
-				       enum dma_data_direction dir)
+/*
+ * Get the physical ranges of the buffer, migrating it first if required by
+ * the importer. @provider is set to the p2pdma provider if the buffer is in
+ * VRAM or NULL if it is in system memory. The caller frees the ranges with
+ * kvfree().
+ */
+static struct phys_vec *xe_dma_buf_ranges(struct dma_buf_attachment *attach,
+					  struct p2pdma_provider **provider,
+					  size_t *nr_ranges)
 {
 	struct dma_buf *dma_buf = attach->dmabuf;
 	struct drm_gem_object *obj = dma_buf->priv;
 	struct xe_bo *bo = gem_to_xe_bo(obj);
 	struct drm_exec *exec = XE_VALIDATION_UNSUPPORTED;
-	struct sg_table *sgt;
 	int r = 0;
 
 	if (xe_bo_is_purged(bo))
@@ -138,49 +144,60 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
 
 	switch (bo->ttm.resource->mem_type) {
 	case XE_PL_TT:
-		sgt = drm_prime_pages_to_sg(obj->dev,
-					    bo->ttm.ttm->pages,
-					    obj->size >> PAGE_SHIFT);
-		if (IS_ERR(sgt))
-			return sgt;
-
-		if (dma_map_sgtable(attach->dev, sgt, dir,
-				    DMA_ATTR_SKIP_CPU_SYNC))
-			goto error_free;
-		break;
-
+		*provider = NULL;
+		return dma_shared_buf_ranges_from_pages(bo->ttm.ttm->pages,
+							obj->size >> PAGE_SHIFT,
+							nr_ranges);
 	case XE_PL_VRAM0:
 	case XE_PL_VRAM1:
-		r = xe_ttm_vram_mgr_alloc_sgt(xe_bo_device(bo),
-					      bo->ttm.resource, 0,
-					      bo->ttm.base.size, attach->dev,
-					      dir, &sgt);
-		if (r)
-			return ERR_PTR(r);
-		break;
+		*provider = xe_vram_p2pdma_provider(xe_bo_device(bo));
+		/*
+		 * Buffer is only in VRAM when peer2peer is possible which is
+		 * checked during attach.
+		 */
+		if (XE_WARN_ON(!*provider))
+			return ERR_PTR(-EINVAL);
+		return xe_ttm_vram_mgr_alloc_ranges(xe_bo_device(bo),
+						    bo->ttm.resource,
+						    nr_ranges);
 	default:
 		return ERR_PTR(-EINVAL);
 	}
+}
+
+static struct dma_shared_buf *
+xe_dma_buf_map(struct dma_buf_attachment *attach, unsigned int types,
+	       enum dma_data_direction dir)
+{
+	struct dma_shared_buf *shared_buf;
+	struct p2pdma_provider *provider;
+	struct phys_vec *ranges;
+	size_t nr_ranges;
 
-	return sgt;
+	ranges = xe_dma_buf_ranges(attach, &provider, &nr_ranges);
+	if (IS_ERR(ranges))
+		return ERR_CAST(ranges);
 
-error_free:
-	sg_free_table(sgt);
-	kfree(sgt);
-	return ERR_PTR(-EBUSY);
+	/*
+	 * dma_shared_buf_map() maps VRAM as one of the P2P types and system
+	 * memory as one of the system memory types. DMA_SHARED_BUF_IOMMUFD
+	 * can be mapped for both.
+	 */
+	types &= DMA_SHARED_BUF_DMA_LIST | DMA_SHARED_BUF_SGT |
+		 DMA_SHARED_BUF_P2P_DMA_LIST | DMA_SHARED_BUF_P2P_SGT |
+		 DMA_SHARED_BUF_IOMMUFD;
+	shared_buf = dma_shared_buf_map(attach->dev, dir, types, provider,
+					ranges, nr_ranges,
+					DMA_ATTR_SKIP_CPU_SYNC);
+
+	kvfree(ranges);
+	return shared_buf;
 }
 
 static void xe_dma_buf_unmap(struct dma_buf_attachment *attach,
-			     struct sg_table *sgt,
-			     enum dma_data_direction dir)
+			     struct dma_shared_buf *shared_buf)
 {
-	if (sg_page(sgt->sgl)) {
-		dma_unmap_sgtable(attach->dev, sgt, dir, 0);
-		sg_free_table(sgt);
-		kfree(sgt);
-	} else {
-		xe_ttm_vram_mgr_free_sgt(attach->dev, dir, sgt);
-	}
+	dma_shared_buf_unmap(shared_buf, false);
 }
 
 static int xe_dma_buf_begin_cpu_access(struct dma_buf *dma_buf,
@@ -230,8 +247,8 @@ static const struct dma_buf_ops xe_dmabuf_ops = {
 	.detach = xe_dma_buf_detach,
 	.pin = xe_dma_buf_pin,
 	.unpin = xe_dma_buf_unpin,
-	.map_dma_buf = xe_dma_buf_map,
-	.unmap_dma_buf = xe_dma_buf_unmap,
+	.map = xe_dma_buf_map,
+	.unmap = xe_dma_buf_unmap,
 	.release = xe_dma_buf_release,
 	.begin_cpu_access = xe_dma_buf_begin_cpu_access,
 	.mmap = drm_gem_dmabuf_mmap,
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index f28550b29f6b..66d2de894b02 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -6,6 +6,7 @@
 
 #include <linux/cgroup_dmem.h>
 #include <linux/debugfs.h>
+#include <linux/dma-buf.h>
 
 #include <drm/drm_managed.h>
 #include <drm/drm_drv.h>
@@ -27,6 +28,7 @@
 #include "xe_res_cursor.h"
 #include "xe_ttm_stolen_mgr.h"
 #include "xe_ttm_vram_mgr.h"
+#include "xe_vram.h"
 #include "xe_vram_types.h"
 
 static inline struct gpu_buddy_block *
@@ -500,98 +502,59 @@ int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram)
 				      PAGE_SIZE);
 }
 
-int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
-			      struct ttm_resource *res,
-			      u64 offset, u64 length,
-			      struct device *dev,
-			      enum dma_data_direction dir,
-			      struct sg_table **sgt)
+/**
+ * xe_ttm_vram_mgr_alloc_ranges() - Allocate an array of the physical ranges
+ * of a VRAM resource
+ * @xe: xe device
+ * @res: The VRAM resource, all of which must be CPU visible
+ * @nr_ranges: Set to the number of ranges returned
+ *
+ * Used by the dma-buf exporter to obtain the addresses of the resource's
+ * blocks in the VRAM BAR for mapping with the P2P dma_shared_buf helpers. The
+ * caller frees the ranges with kvfree().
+ *
+ * Return: The ranges or an ERR_PTR() on failure.
+ */
+struct phys_vec *xe_ttm_vram_mgr_alloc_ranges(struct xe_device *xe,
+					      struct ttm_resource *res,
+					      size_t *nr_ranges)
 {
 	struct xe_tile *tile = &xe->tiles[res->mem_type - XE_PL_VRAM0];
 	struct xe_ttm_vram_mgr_resource *vres = to_xe_ttm_vram_mgr_resource(res);
 	struct xe_res_cursor cursor;
-	struct scatterlist *sg;
-	int num_entries = 0;
-	int i, r;
+	struct phys_vec *ranges;
+	size_t nr = 0;
+	size_t i;
 
 	if (vres->used_visible_size < res->size)
-		return -EOPNOTSUPP;
+		return ERR_PTR(-EOPNOTSUPP);
 
-	*sgt = kmalloc_obj(**sgt);
-	if (!*sgt)
-		return -ENOMEM;
+	/* MMIO is only mapped for peer to peer DMA, which needs a provider */
+	if (!xe_vram_p2pdma_provider(xe))
+		return ERR_PTR(-EOPNOTSUPP);
 
 	/* Determine the number of GPU_BUDDY blocks to export */
-	xe_res_first(res, offset, length, &cursor);
+	xe_res_first(res, 0, res->size, &cursor);
 	while (cursor.remaining) {
-		num_entries++;
-		/* Limit maximum size to 2GiB due to SG table limitations. */
-		xe_res_next(&cursor, min_t(u64, cursor.size, SZ_2G));
+		nr++;
+		xe_res_next(&cursor, cursor.size);
 	}
 
-	r = sg_alloc_table(*sgt, num_entries, GFP_KERNEL);
-	if (r)
-		goto error_free;
+	ranges = kvmalloc_array(nr, sizeof(*ranges), GFP_KERNEL);
+	if (!ranges)
+		return ERR_PTR(-ENOMEM);
 
-	/* Initialize scatterlist nodes of sg_table */
-	for_each_sgtable_sg((*sgt), sg, i)
-		sg->length = 0;
+	xe_res_first(res, 0, res->size, &cursor);
+	for (i = 0; i < nr; i++) {
+		ranges[i].paddr = cursor.start +
+			xe_vram_region_io_start(tile->mem.vram);
+		ranges[i].len = cursor.size;
 
-	/*
-	 * Walk down GPU_BUDDY blocks to populate scatterlist nodes
-	 * @note: Use iterator api to get first the GPU_BUDDY block
-	 * and the number of bytes from it. Access the following
-	 * GPU_BUDDY block(s) if more buffer needs to exported
-	 */
-	xe_res_first(res, offset, length, &cursor);
-	for_each_sgtable_sg((*sgt), sg, i) {
-		phys_addr_t phys = cursor.start + xe_vram_region_io_start(tile->mem.vram);
-		size_t size = min_t(u64, cursor.size, SZ_2G);
-		dma_addr_t addr;
-
-		addr = dma_map_resource(dev, phys, size, dir,
-					DMA_ATTR_SKIP_CPU_SYNC);
-		r = dma_mapping_error(dev, addr);
-		if (r)
-			goto error_unmap;
-
-		sg_set_page(sg, NULL, size, 0);
-		sg_dma_address(sg) = addr;
-		sg_dma_len(sg) = size;
-
-		xe_res_next(&cursor, size);
+		xe_res_next(&cursor, cursor.size);
 	}
 
-	return 0;
-
-error_unmap:
-	for_each_sgtable_sg((*sgt), sg, i) {
-		if (!sg->length)
-			continue;
-
-		dma_unmap_resource(dev, sg->dma_address,
-				   sg->length, dir,
-				   DMA_ATTR_SKIP_CPU_SYNC);
-	}
-	sg_free_table(*sgt);
-
-error_free:
-	kfree(*sgt);
-	return r;
-}
-
-void xe_ttm_vram_mgr_free_sgt(struct device *dev, enum dma_data_direction dir,
-			      struct sg_table *sgt)
-{
-	struct scatterlist *sg;
-	int i;
-
-	for_each_sgtable_sg(sgt, sg, i)
-		dma_unmap_resource(dev, sg->dma_address,
-				   sg->length, dir,
-				   DMA_ATTR_SKIP_CPU_SYNC);
-	sg_free_table(sgt);
-	kfree(sgt);
+	*nr_ranges = nr;
+	return ranges;
 }
 
 u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man)
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
index d77f067d197b..f73a3e54a228 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
@@ -8,7 +8,7 @@
 
 #include "xe_ttm_vram_mgr_types.h"
 
-enum dma_data_direction;
+struct phys_vec;
 struct xe_device;
 struct xe_tile;
 struct xe_vram_region;
@@ -18,14 +18,9 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
 			   u64 default_page_size);
 int xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_vram_region *vram);
 void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root);
-int xe_ttm_vram_mgr_alloc_sgt(struct xe_device *xe,
-			      struct ttm_resource *res,
-			      u64 offset, u64 length,
-			      struct device *dev,
-			      enum dma_data_direction dir,
-			      struct sg_table **sgt);
-void xe_ttm_vram_mgr_free_sgt(struct device *dev, enum dma_data_direction dir,
-			      struct sg_table *sgt);
+struct phys_vec *xe_ttm_vram_mgr_alloc_ranges(struct xe_device *xe,
+					      struct ttm_resource *res,
+					      size_t *nr_ranges);
 
 u64 xe_ttm_vram_get_avail(struct ttm_resource_manager *man);
 u64 xe_ttm_vram_get_cpu_visible_size(struct ttm_resource_manager *man);
diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
index dcedd8cfd731..c41d7e9baaad 100644
--- a/drivers/gpu/drm/xe/xe_vram.c
+++ b/drivers/gpu/drm/xe/xe_vram.c
@@ -5,6 +5,7 @@
 
 #include <kunit/visibility.h>
 #include <linux/pci.h>
+#include <linux/pci-p2pdma.h>
 
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
@@ -320,6 +321,11 @@ int xe_vram_probe(struct xe_device *xe)
 		return err;
 	drm_info(&xe->drm, "VISIBLE VRAM: %pa, %pa\n", &lmem_bar.io_start, &lmem_bar.io_size);
 
+	/* Required to export VRAM to other devices for peer to peer DMA */
+	err = pcim_p2pdma_init(to_pci_dev(xe->drm.dev));
+	if (err && err != -EOPNOTSUPP)
+		return err;
+
 	remain_io_size = lmem_bar.io_size;
 
 	for_each_tile(tile, xe, id) {
@@ -355,6 +361,21 @@ int xe_vram_probe(struct xe_device *xe)
 	return devm_add_action_or_reset(xe->drm.dev, vram_fini, xe);
 }
 
+/**
+ * xe_vram_p2pdma_provider - Get the p2pdma provider of the VRAM BAR
+ * @xe: xe device
+ *
+ * Return: the provider, or NULL if the device has no VRAM BAR or the BAR
+ * cannot be used for PCI peer-to-peer DMA
+ */
+struct p2pdma_provider *xe_vram_p2pdma_provider(struct xe_device *xe)
+{
+	if (!IS_DGFX(xe))
+		return NULL;
+
+	return pcim_p2pdma_provider(to_pci_dev(xe->drm.dev), LMEM_BAR);
+}
+
 /**
  * xe_vram_region_io_start - Get the IO start of a VRAM region
  * @vram: the VRAM region
diff --git a/drivers/gpu/drm/xe/xe_vram.h b/drivers/gpu/drm/xe/xe_vram.h
index 38425d81f777..3abe6c6e50f9 100644
--- a/drivers/gpu/drm/xe/xe_vram.h
+++ b/drivers/gpu/drm/xe/xe_vram.h
@@ -8,12 +8,14 @@
 
 #include <linux/types.h>
 
+struct p2pdma_provider;
 struct xe_device;
 struct xe_vram_region;
 struct ttm_resource;
 
 struct xe_vram_region *xe_map_resource_to_region(struct ttm_resource *res);
 int xe_vram_probe(struct xe_device *xe);
+struct p2pdma_provider *xe_vram_p2pdma_provider(struct xe_device *xe);
 
 struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 placement);
 

-- 
2.54.0

