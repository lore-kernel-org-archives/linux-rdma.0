Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796978023;
	b=CBjpn3z3Wzs1QSUzLpOGmg4Crob1SfZi+gPq0oyiNwTHVVwdnO0R4m+//fpBiIb9NzpH
	 HPRVIlC2pvcyozI7AnEBxQSi3mHM+qgeOaa8AqQeobcnPrgDItwGTE3KF5ooD/RcahzDn
	 uysblURlGlPc72RrCRUVERrPCws8Ihrpe9+z1cbJvtP5iaHoH+78xRcfQ2+AfuIhRV9/4
	 vcqKnKJ6Xrdya2BYmSFnywWKbLHnShBI/OjT88ResWd7q8bAiEA5xCZD8OJ+Fu0H9DAfL
	 Gl7hzBu2++Br2sIj8UtSZzsy7tnTGpCZzyOZ2V8RPhTqECVbXt4QjkRRkyxWpDqVXsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978023;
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
	bh=19nzyEgVK3Pe2KiRWiiIINQIee3/PcF5XFaG/c7TbVY=;
	b=jbxavVMzY5ZpRtMmi93CjIbVh6Bf55Ira37SzH5N7mKXkJ0TsAhq40HZnNvY3LAA7wM4
	 Jt7bbw1cL01nFDFwZWVDj5ZbF71C+dPtrRON6dcHGCsfwHW2PYZTATdHvwajZ2MbSlcZF
	 GHvjurjhUIygFevbxNzr0dpMWMsc0EPMorMZNQVaIHCVcYzUj02ruJSXOVWmNRyIoCpMT
	 F2peYtzZoTmm59sJSCVMxUPp+YKVSqU9XxIG/Pt+p4esQ/ePYlcKKgux7zwoyMxp432xF
	 IZ/F/fsdvIVTOy5r4ljmf+mpiHWz50E4caYikjvAhKr1uDW2l4/wmBcER8p6jygmlyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HzIopkwk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.13
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010013.outbound.protection.outlook.com [52.101.56.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675CA606A6A1;
	Fri, 11 Dec 2026 08:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675CA606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=HzIopkwk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CW0wFWBPR6Iu0A/M8QouCxQwt2g6Vx5uqjxBZ7zPwpCWFfPoV/Mi6oWtGmqlOZF9KQc+TimFq7znaQPzgdt43u0EyRYnfg0je2NjiYAtA8Ybo/jNuKkE2HAIzQ0aF+24DAvZhKWzfAPuhoxTlTFElsxNfp1EQvqE7q0yxK7hucOb2ZcK1fhv89GNO9XRid8n438W+1nUBFVWXGCXSdcKQvnDCUzGQi0b0hdMN30eJ5uA/+W4PXfPuUfHbzHZTfrePIMMatCq1nra/N/an4H+n/8r5x9bRiizsgZ6oB5gGFcN8fuFkZULUVrgmvuCqrekAITO3WWEYU+9I5Y2bdvHYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=19nzyEgVK3Pe2KiRWiiIINQIee3/PcF5XFaG/c7TbVY=;
 b=jtyrV9ixNX2CkDHEPTyg0Qs6ByfbIU3gsHJul92B3vGLUHw+E06iyaQuJ1Bur/PxR7Sk4BX/Tve33JrOonVfigNRXzxuuwJ+RJ3z/l4iHqny8F1DCxugxcIQJZo4AW45rZQ5UeMP9sP90KIKezrkPDlI0uh8RDYgl7aoLMCNIAoVMy3K8wyRlRtC1iMABYyFV/WTjoX08YgiZJvvcM9jZtLjMuVEbj0rWz7Y7Z+y9NcS1u70KBvtZFDgmTJKMCRaCE18tOYuT/Snj4MdukIzkORAKJbcatZIiaE7Ll7Mj+yffViGmxsqtbVb0lqofvPMK2R1e/p9vr4r5bn8T9ZEZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=19nzyEgVK3Pe2KiRWiiIINQIee3/PcF5XFaG/c7TbVY=;
 b=HzIopkwkhy5M8VAVyOsSaSQOZFdwoDwGYYKcBRWpRVPIiFNxlrWV9E39CFdntawLaSrfRQypxd0F7OjugRnJ5lWpxy04USUTpfqe3+4UyvG8mJKRQ+7bGToZTT4bFFM6Fa/qm+P9yI8fbkEtzR5EMB05KZ+IUzdOceDWidWrEufUhtIus3aNHPUh3iGlukQgYWXSVQGcc94v5txuOZIsvBriT6oN7AAukNJgO9J4kCaA0piUxj82Jed9q1KMb+Hcd20woxPVx1jDcXUAKr+8/TotQTggQryK8YaTSETRIDZy4BpOwFHHhSQTXe3eiptVWkraYQw0rve44T9Vsi5B1Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by MN0PR12MB6317.namprd12.prod.outlook.com
 (2603:10b6:208:3c2::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 08:33:28 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 08:33:27 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Fri, 11 Dec 2026 19:32:06 +1100
Subject: [PATCH 10/17] dma-buf: Add dma_buf_map_shared_buf() for importers
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-dmabuf_shared_buf-v1-10-7bb2331c1de5@nvidia.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796977949; l=6841;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=kpspAjQDLeWjDWZTjw03wbAXebWQ9hvdoWTAN6kVr1M=;
 b=qiSZDWFcGEEcpQW5Cd9JX7ozmjvHdZg7iKkouXsA7tHAWcfY3sxp5c2vvtTOWhDcSpLmGa3of
 +Yk7dduERCVBMdpuuABprgiySo2k1+SGrFVMFVSbmmGhrFi5WIqs7YL
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5PR01CA0032.ausprd01.prod.outlook.com
 (2603:10c6:10:1f8::9) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f3e76f67-1767-4c06-22b7-08df57616ded
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|366016|1800799024|5023799004|261102130727099003|11063799006|261009223027099003|261026140227099003|18002099003|22082099003|261026121527099003|56012099006|921020|261022075727099003|261102123227099003|261022105027099003|10067099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	dYhoalVx2arPmJI4jHz5y2TMnieWR6oXFDWygLg5P3ztC3a5RP1nkytgNlq4SHCqxH+JoKmRPeTidQ2cNrJ9CvzmNEbrcyffP3KRwxXJM661gMdCnhHz2tvmF9ivKtJ9gHV/GmMWQ2DB9/3zlNg3kwtBnTzO97E7Raajrm9HTeohib42osVcA8BmDBwCReccMdqQUel221b+GhDoT7dQcdyRA/L68Lm6rDmVNzCni8xk3FScbrqWO/EXHD0luG2w7Z28D7MEUYO72Q5EOuv+a3ce+4P5m+dSi/VxuYX9yv2hcBgAA1acaJpAHyYDBpHbojGzz7umACGC80rluG5joVX8KDWC4uQizocwHEmRtAuihm6TC37eiYnWiQ3KOl63NNhp6c2cKtpby3t63CedBClNdb3DFuqQJb7bfcHWH9GcJ4Bm+n4TfOe6aTOiqEl+xkpPy0mgqR/OpSpPo/0CRXLn1z8GFsTKvRaCbSYcTxdP+LkFs1oJB2dzxX1POJdOFEJzWCUocI8TLvTs36JMR5L2ZtBWNnxYTjdUMp+plPWF7gG6YqKO5xXimSkuocuQvMZI6p2U9ABad9LYUs03OrbIaCmOq21tCbRs7WCpAuu/OerzGa8SOv2SwAYf82NLeGnoQeJ90rb5B+EU06fcK096t6Q1NISHvnIEFXl5MaY66StCpv1c5Z5+E5r7BZhAYpGCcWwjiKIhyezsPIoiZA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(366016)(1800799024)(5023799004)(261102130727099003)(11063799006)(261009223027099003)(261026140227099003)(18002099003)(22082099003)(261026121527099003)(56012099006)(921020)(261022075727099003)(261102123227099003)(261022105027099003)(10067099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WkZqTEZ1RmdJUnF6cTlKQWZZN3pMVXJCc0QvdDBkRSt1dEJDcktaWXRZN1RU?=
 =?utf-8?B?YkVNN1l3c2tHYTVoMS9hWDNPK1lMa1Q1RWp1THI0dk9teGdzN2E5TDl3ZExU?=
 =?utf-8?B?MG1EZ1ppYkNLaVUzL1hYR0VYMXhKczBnam5QV1g0RXJQOE1xK2U5V1g0TTJl?=
 =?utf-8?B?TjU4eUdyQ3MxVFVMb3laMzdqYzBpd3lDKzZSbDhiUXIrWXpuSTBXdFZQMU4z?=
 =?utf-8?B?UElrMGFUQi9XdmRwYlF5VXRGUGV3QVlqMWM3NEdBa3R6NEl5a0svY3E2djZY?=
 =?utf-8?B?RVhPOEt3YVJJVktXcHZ0S3NsWTZ5ZktmWnJTUmZxZG9vM3kxQjFjc0F1Tmw4?=
 =?utf-8?B?ZHVKTzMyL3VQRWt5bVRTVXJSMWxZY2ZwOThza1ZKQmZFaHdhMURMUUVQaURT?=
 =?utf-8?B?dzJlaDFmWElxTGFqZ1dEZVpOMnRIZU1jS2NsS3k3OVJQL0QvRjhTZGVVby9y?=
 =?utf-8?B?ekFVZTg5THR1cGhkTnJ5QzRxTE1mVkJZeHo5MWhKN3FqU3ZSYURoQXRnSCtP?=
 =?utf-8?B?WkpCWlNXc0JXbHBRRElXK0F0Z2U2bS8yY28yNjFkNVpsVC9mSkdaUkVJUldZ?=
 =?utf-8?B?UHNua2tMcWl4TlZvemk3dlNTUEp4WC9zT3FmYm9zRTc4T0JaK0xpY0xHazZP?=
 =?utf-8?B?R0NNc1N0SVA1SmgrMC9pMkordTgwTFdnb3I3YmVoNDB1cXhaZjd4ckdXUUNr?=
 =?utf-8?B?Zm15MHZTNTJ0TENHb3pkbG5Jd1FwQXF2Q1lZeWJHZmg5ZExEaWdEMms0OGdl?=
 =?utf-8?B?Z2l1amNVa1NwVlRRbUR2VW1WMHhldnBiMGpWU0tuK1pPc0RvZ0t3R3J0UHRY?=
 =?utf-8?B?OGVwV1RqOGZMeGFlS1B6aUVmRVRNWWJna0dNajdwcmhKR2RqaE5Mckd5SHFC?=
 =?utf-8?B?Z2RZVUZqZ0UveEVOdHpNUmJMSDVRejZjWHFpUEd5dlFaMkk4dGJHK2tSeElL?=
 =?utf-8?B?OHl0OFRMVmZMSm0zVkUzOWcvY1ZqQ29xSC9Kd3Y5Q29BRElJY1FTV00xd1RI?=
 =?utf-8?B?b21ndy9MUHpwc0t5cXJPOXBOZ0hnVksxQnZMV1IyaTZNaFFPTFJMYTRvTlNr?=
 =?utf-8?B?b1VOaUJkb1A0WTBqUjNQMU1IaGN2c0lYWUtXVEN3ZVRzb2NGK3VXZHpHL3FW?=
 =?utf-8?B?dlBPeHRPUEQvZTQyOE44bDdVcDA0TG1rNTJ4ZlB4UjdtM1BVU05BbExwdmtY?=
 =?utf-8?B?MllSU2dJemg3Y2pMU1hDYU05ZEVtKzNWUzBkWU14REM4OWgyRXJ2bVJJTGlQ?=
 =?utf-8?B?b05jRzFMVkk4MXg5N2lZOXBUNGxDRXlOWW40Q0ZCWVRjZnpkcjZQWnFPeUVI?=
 =?utf-8?B?aVZCMUs2QTBJdmxkYzh6U0VrOSswVHlUWFpiMitObjJuc2xZbTh4TUw5cHZI?=
 =?utf-8?B?dWZWVndPU0xOWThRSytlc1pkR0dTeFJUS3pGaTBDY1oybjdTVGpPN0NpWkNK?=
 =?utf-8?B?Q2cwVjNqQ3NCbHNtTUY2NmFNckdMZFRWMWdERWJ1Yk1uczZDc2dhRUwrOEth?=
 =?utf-8?B?eDlyaWQ5NHY1L2c2MDJKN0VYTkoweUZrelRzRXhJZURMblgzeWcrQ1YxQnly?=
 =?utf-8?B?a2g5ZU9FUVIwWFJHMk01OVZla20wYTU5bzlObXFZV1p5ZEZucWpnNjJTYVZL?=
 =?utf-8?B?UjBaS0loSU93TlVTSjBtb0Erbk1pWC9RSDhsSUpkcFdRbFFDWWQ3VUN1WVVj?=
 =?utf-8?B?SmhqWHgzMmZobU5raEI4eW5XM05CTHh4Vm1CVHA1YStoaDZZTWx6VFNLWmxT?=
 =?utf-8?B?amFKOHQvWExlWDZUaDVGTXNGTHN2cnVQU1J6dng1NFMrQWFtRDFwcjNGbXc1?=
 =?utf-8?B?UGpoc2VDN084Sis2Y1hnUVZOV2NDSHpzUWc5M0VFaGZNWHNtTkxvNFNtVE1S?=
 =?utf-8?B?MFZISlg5SU5ObE5KQVlGdm1ucEtVU2ZKNDUzUWxjZ1JsNW56MjUvQ1U3Y0pE?=
 =?utf-8?B?bHU0ZSs0T1F0RUF1VHhET1Y4L0VrQVlqanBXUGpVeElnMjNCMkYzTEg1NnpT?=
 =?utf-8?B?aXE4aURPME9mUTRId1NsZjVzOWd2OWozelRYd0h3MHhhbjJEVFJHTEFEa3ZL?=
 =?utf-8?B?a2Z1L0dQaFhPRVc1RmtpUHpRbVRSbzhvVENTa3pMa3FDSU1hMFV5WldpSlhG?=
 =?utf-8?B?K0Vpc1NKYzZXUmdGdkxRQTFlRWFaY1dteFQ3UU1HR2Z4OVN2REV4Sytkakpj?=
 =?utf-8?B?MUU5VWxyRUJIZ0creEdtQzFIdWpINWplQzFMdXFGcUw2ZW81bTJncnNmTnpk?=
 =?utf-8?B?QWs1QWtGRGppSmxicFF2Qlc1MElXVUpqeGJ5dXhBUHpaOU5Xdlc1TmxSSWZ1?=
 =?utf-8?B?YlhRRHMvNXFUSkR5UjJTK3Jzc01ITjgvZUIvd05aYlpDTTBRZ3g5dz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3e76f67-1767-4c06-22b7-08df57616ded
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 08:33:27.8766
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oeVmuEzAm4d2IEwOKaB960H1PzuiWodTOAgRMXEGm+Tb/V20zbtewDDnBVnTEfnxI5gc1F/VLwahmVHk2/np/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6317

The sg_table is a poor fit for what DMA-buf exists to exchange. Every
importer has to walk a scatterlist to get at the addresses it actually
wants, and an importer such as iommufd which wants something other than
DMA addresses for a device cannot be served at all. Exporters mapping
with the dma_shared_buf helpers can map other types, however
dma_buf_map_sgt() only ever asks them for an sg_table.

Add dma_buf_map_shared_buf() and dma_buf_unmap_shared_buf() as the
alternative to dma_buf_map_sgt(). The importer passes the types it
accepts as a mask and is given the struct dma_shared_buf the exporter
mapped. That is opaque to the importer, which finds out the type it was
given with dma_shared_buf_type() and reads the result with the
dma-shared-buf helper for that type, eg. dma_shared_buf_dma_list() for a
list of DMA addresses. Every importer maps through the same function
whatever it wants, so pin-on-map and the fence wait for static importers
work the same as for dma_buf_map_sgt().

One type is never converted to another. An importer gets one of the
types it accepts or -EOPNOTSUPP, which is also what it gets from an
exporter that only implements map_dma_buf(). An importer which has to
work with those can fall back to dma_buf_map_sgt() until every exporter
is converted.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-buf.c | 112 ++++++++++++++++++++++++++++++++++++++++++++++
 include/linux/dma-buf.h   |   5 +++
 2 files changed, 117 insertions(+)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index d3ebe4d48e09..0b37da303a52 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -1073,6 +1073,8 @@ static long dma_buf_map_wait(struct dma_buf_attachment *attach)
  *     - dma_buf_unpin()
  *     - dma_buf_map_sgt()
  *     - dma_buf_unmap_sgt()
+ *     - dma_buf_map_shared_buf()
+ *     - dma_buf_unmap_shared_buf()
  *     - dma_buf_vmap()
  *     - dma_buf_vunmap()
  *
@@ -1442,6 +1444,116 @@ void dma_buf_unmap_sgt_unlocked(struct dma_buf_attachment *attach,
 }
 EXPORT_SYMBOL_NS_GPL(dma_buf_unmap_sgt_unlocked, "DMA_BUF");
 
+/**
+ * dma_buf_map_shared_buf - Map the buffer for an attachment as one of the
+ * types the importer accepts
+ * @attach:	[in]	attachment to map the buffer for
+ * @types:	[in]	mask of enum dma_shared_buf_type describing which
+ *			types the importer accepts
+ * @direction:	[in]	direction of DMA transfer
+ *
+ * Called by importers as the replacement for dma_buf_map_sgt(). The exporter
+ * maps the buffer as one of @types and the importer determines which type was
+ * used with dma_shared_buf_type(). The importer accesses the result with the
+ * helper for that type. The importer unmaps by calling into the exporter with
+ * dma_buf_unmap_shared_buf().
+ *
+ * DMA_SHARED_BUF_SGT and DMA_SHARED_BUF_P2P_SGT must not be passed in @types.
+ * Legacy importers which need an sg_table call dma_buf_map_sgt() instead. New
+ * code should not use sg_table and should instead use the dma-shared-buf
+ * methods.
+ *
+ * The exporter chooses what type to use based on its order of preference and
+ * what the importer is capable of.
+ *
+ * An importer whose attachment allows peer2peer must accept a type that can be
+ * MMIO.
+ *
+ * The same rules apply as for dma_buf_map_sgt(): the dma_resv lock must be
+ * held, the backing storage stays pinned for as long as the mapping exists
+ * and dynamic importers must wait for the exclusive fence of the buffer's
+ * &dma_resv first.
+ *
+ * Returns: the mapping, -EOPNOTSUPP if the exporter can't map any of @types
+ * or another ERR_PTR on error. May return -EINTR if it is interrupted by a
+ * signal.
+ */
+struct dma_shared_buf *dma_buf_map_shared_buf(struct dma_buf_attachment *attach,
+					      unsigned int types,
+					      enum dma_data_direction direction)
+{
+	struct dma_shared_buf *shared_buf;
+	long ret;
+
+	might_sleep();
+
+	if (WARN_ON(!attach || !attach->dmabuf))
+		return ERR_PTR(-EINVAL);
+
+	/* The sg_table types are only for dma_buf_map_sgt() */
+	if (WARN_ON(!types ||
+		    (types & ~(DMA_SHARED_BUF_DMA_LIST |
+			       DMA_SHARED_BUF_P2P_DMA_LIST |
+			       DMA_SHARED_BUF_IOMMUFD))))
+		return ERR_PTR(-EINVAL);
+
+	/* An importer that allows peer2peer must accept a type that can be MMIO */
+	if (WARN_ON(attach->peer2peer &&
+		    !(types & (DMA_SHARED_BUF_P2P_DMA_LIST |
+			       DMA_SHARED_BUF_IOMMUFD))))
+		return ERR_PTR(-EINVAL);
+
+	dma_resv_assert_held(attach->dmabuf->resv);
+
+	if (!attach->dmabuf->ops->map)
+		return ERR_PTR(-EOPNOTSUPP);
+
+	ret = dma_buf_map_pin(attach);
+	if (ret)
+		return ERR_PTR(ret);
+
+	shared_buf = __dma_buf_map_shared_buf(attach, types, direction);
+	if (IS_ERR(shared_buf))
+		goto error_unpin;
+
+	ret = dma_buf_map_wait(attach);
+	if (ret < 0) {
+		__dma_buf_unmap_shared_buf(attach, shared_buf);
+		shared_buf = ERR_PTR(ret);
+		goto error_unpin;
+	}
+	return shared_buf;
+
+error_unpin:
+	dma_buf_map_unpin(attach);
+	return shared_buf;
+}
+EXPORT_SYMBOL_NS_GPL(dma_buf_map_shared_buf, "DMA_BUF");
+
+/**
+ * dma_buf_unmap_shared_buf - Unmap a mapping returned by
+ * dma_buf_map_shared_buf()
+ * @attach:	[in]	attachment to unmap buffer from
+ * @shared_buf:	[in]	the mapping returned by dma_buf_map_shared_buf()
+ *
+ * Called by importers to unmap the buffer. The importer must stop using
+ * everything it obtained from @shared_buf before calling this.
+ */
+void dma_buf_unmap_shared_buf(struct dma_buf_attachment *attach,
+			      struct dma_shared_buf *shared_buf)
+{
+	might_sleep();
+
+	if (WARN_ON(!attach || !attach->dmabuf || !shared_buf))
+		return;
+
+	dma_resv_assert_held(attach->dmabuf->resv);
+
+	__dma_buf_unmap_shared_buf(attach, shared_buf);
+	dma_buf_map_unpin(attach);
+}
+EXPORT_SYMBOL_NS_GPL(dma_buf_unmap_shared_buf, "DMA_BUF");
+
 /**
  * dma_buf_attach_revocable - check if a DMA-buf importer implements
  * revoke semantics.
diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index 2e26d2432c5e..abe261329a1b 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -621,6 +621,11 @@ dma_buf_map_sgt_unlocked(struct dma_buf_attachment *attach,
 void dma_buf_unmap_sgt_unlocked(struct dma_buf_attachment *attach,
 				struct sg_table *sg_table,
 				enum dma_data_direction direction);
+struct dma_shared_buf *
+dma_buf_map_shared_buf(struct dma_buf_attachment *attach, unsigned int types,
+		       enum dma_data_direction direction);
+void dma_buf_unmap_shared_buf(struct dma_buf_attachment *attach,
+			      struct dma_shared_buf *shared_buf);
 
 int dma_buf_mmap(struct dma_buf *, struct vm_area_struct *,
 		 unsigned long);

-- 
2.54.0

