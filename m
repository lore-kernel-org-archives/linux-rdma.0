Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796108884;
	b=bz0wJj7oF1Onu8m1pT4dT24ZC0quv7jKBXvkG5BPCZXZa2U/0rDjJ3Ph7Jogt8NuN8ub
	 PYIUyk5qDPVB8/+wm7UbWyD+T9v3YpbG6rUoFtkZ19VerTtsuE8nW3Rtjr2vtPiJB/HV+
	 oViCQQvcpyVMd31uLgBBKki0yn5hGVEdBKjYg1VVXQdBoZpF51IoRP67g0EdCc4X6+AUj
	 TRJyQ2pTdw/MSnhdXd2OV1PVE8BfWY6p5yX9hL8BGAdjGoPa1dIyeSmKaiAymokw0bvsH
	 GAL4zV2PtcGFIOuRcbtpkKymz0E3w1Iy1vWQypOsOkdFktwo3c7IJZrQGxZvVzbIVHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108884;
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
	bh=g+AqKmmrg18v21xI0I+FmB36TYFtwt3W8HczNiWdR7o=;
	b=nB90uVatmLn2WV8d9JuODON0hca7lAZOYm/5IWc8PCIo0ao81fDpQl+Ky9uvZUU8KY/x
	 3SAuaFAQQ+ntjaV9yKbL4StJQbuG5SOJsItZDojyLLL7qaobPo/GQ0/9gHm+LzbG9eYhM
	 1aOYtDB+bBp664o4jMQ5NpnsP2lKZ1fJwltuofw889oML9TBvaSJt7X+voORyORbOBc2x
	 fMCdhMSUT92WPssdxmIxb8XqGEV4RzEu8iUXIWElNkvBOY5159KbxY6a1N6Dv9NBNbdZw
	 yoxOWF81qv/9Wi3+5PggAVOL4vB8kq33x8g6vGM+X10n9a4/OEbJGUJaNcSXJnCJECA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ei9IGnTk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.30
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013030.outbound.protection.outlook.com [40.93.201.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 884D3606A6B5;
	Tue,  1 Dec 2026 07:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 884D3606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ei9IGnTk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fX5vz0oOFHRuhE+oQpmYyzIkem720gtRPoiuXo4mxLgyiVu0TJCkv1OmK9rae1SfC6gydRoObvGVcOroc5NUidSBisP+4ws0NZ7gt1OVVlS06jTZIHReJDaNZN0sbx737x25LjI+buQki607pBVBuWE/iHm7+rC9nqQkCOToMpKOehF41EGkN4CY5iCR4gATkPyt1ZvwBbir1imsLf3WMdPLRpsuD3XCBpWFXNK6ASBOShJ9blHS4a9jTP37xHufdEWL2JVzjuONF920abPm30YSQjAn2GEl9G+UB8Y5y6lsQ3K5HWp1AOajMWhAz/4t/ZUz0tMSGJIwaMjG+qeLMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g+AqKmmrg18v21xI0I+FmB36TYFtwt3W8HczNiWdR7o=;
 b=WwWLTXmiPazpIwRzhlhq7kSia2wkt62YQq38cGQKINeLK+cLWbN8JZgebP8hxTewRFXDAbkB1WOmHpUArGtaTUymyjZrRXrhbhPDSE9JLtGchxbiRK/g1QhJKHFmU/rzxI8ppLK844RNgD4LMLB5yFggs58q9wjDrierhcxevZx7uj2Z988ug7XDBfjwb8l2n0e/V9KJwv0SdQMGeDJ8nsWh3WLUpycI6WdksfT4zhD4RBtu8gmyhAFOW1P8opWwSxOQmgTAr4Kdf5WLJfjr9LbkZ5kvOUALdlgdhbYpgBayn5B+vHTMmb9z0Hnu120XWdVRefKZelu7DzOg64lroQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g+AqKmmrg18v21xI0I+FmB36TYFtwt3W8HczNiWdR7o=;
 b=ei9IGnTkdyEopqHnoc24IpWMulBYRC2wdxhv1Cq9wkxNJAPu91kCK688iEJSGlRHt1U9rGlLwZ0hbRo7qyGw8Ui0amHKgtsGJ4bO03sgSjgzLSsybVQkKLjl1kzLYmNEEqCDW3nMzGuFwaa915r81+p5Ubg31I2aCFcoiN9wAdRLB8BRl/PuJQGbXVcSFs8NynKYCN9WoMLxLQXyAxr2rJ95TuPAr7NwcHTCm2nI9XSgLhJ/hLZWjf50r30HN9hCrlXYfHImLA3mCcQ9I9WfB39HNLf2XAQTY4NQ5rdT/no6DW4XORB7oj7wqfjqN8BHDcOC25SK7bJsoW6hmdKE5A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 (2603:10b6:806:52d::14) by PH8PR12MB6721.namprd12.prod.outlook.com
 (2603:10b6:510:1cc::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:07:46 +0000
Received: from SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777]) by SA3PR12MB598757.namprd12.prod.outlook.com
 ([fe80::e206:100:5946:a777%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 07:07:44 +0000
From: Alistair Popple <apopple@nvidia.com>
Date: Tue, 01 Dec 2026 18:06:24 +1100
Subject: [PATCH RFC 08/16] dma-buf: Factor out the pin and fence wait
 around the exporter's map
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-8-b672717c7fc9@nvidia.com>
References: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
In-Reply-To: <20261201-dmabuf_shared_buf_v1_xe_rc5-v1-0-b672717c7fc9@nvidia.com>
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
 Alistair Popple <apopple@nvidia.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796108809; l=3694;
 i=apopple@nvidia.com; s=20261105; h=from:subject:message-id;
 bh=eS+v0Z1Lcz2WySaMpInrY+L2xJ931aNRrNEmX41jSo0=;
 b=wKVLC7dz0z3qlBMqMwOfGirb2Uq653N6Y9RdzZGyc3tXB39b44pzqUDUZrVyjLPMVKJkZuc4S
 ZtrYRCLKo3rA4hCY7IG/02TV+a3dXWnLzdhQVAGEB2znBjCKsxev36L
X-Developer-Key: i=apopple@nvidia.com; a=ed25519;
 pk=WdWPT9rAq3YNfXldbGv1NSGVLGxzQGFGJvRUiShhNqs=
X-ClientProxiedBy: SY5P300CA0098.AUSP300.PROD.OUTLOOK.COM
 (2603:10c6:10:248::21) To SA3PR12MB598757.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SA3PR12MB598757:EE_|PH8PR12MB6721:EE_
X-MS-Office365-Filtering-Correlation-Id: 3967c0dc-6d4b-43d1-4710-08df4f79cc34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|1800799024|366016|23010399003|11063799006|261009223027099003|18002099003|22082099003|921020|10067099003|261028144727099003|56012099006|261026121527099003|261102130727099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	B4W6XsmieCKR9C9LvaF1fV3vhNgZ5OVklqP1tTmgSnaa0NFMaFZwCXbPrLsOcrmisfv7Lnfm7+BecTDgRv8HwFFwTZJbcAAyzfsYEVcaX/lDbuuH3sDNHhiBhN477faZcs8Ais0cgrA5q3N/l3fCxEu1joOLVnCdCo/iI9jAXz2q9bHuoxO1Fr75Zz3E+elcgLh5AjsY3YpWSVEQN0ik4dEDSKNXxTUtbqB4AM1G06jRQw/Ot2idvS9qKNUKWIKCn/piJmxH/8zjCRfkurhOtXRM7dfuzOVicQT8pI9WkUfVCGqmjiDR2n4w7m51Yb36A9WeanO/zjdE9x+up1kl5uyyGCV1aJpHXZnFMUv6ge5PBqw2q8d7jdvzJKFor9Ki9pOyeQe8l6eq68IG4LqFJgfozWpcaQpClfbb50FWW0p608maq5tvwye3tPKtuZ93k9YOhLfqvDyZrq7K5/6Cc4fMw+zlp3HM2b815UbVadK4qUY/BsoS2OMSl6EXb5egl3XmgUN8JkZcUei6DC0n2zGnfcY1ijMulQn8kNk5k76e9SYDFtyVjDXl7FslJGjAdNHE3fgJbh7tWEM/d2EGeZfsASJHaqpUybZOvjSKjfzd6lsDsyrpPr5j9Z3lrxgETuojREbfm3UDlOQtLOEa7+LSDWPM4jsJeqCkVR0QcgB3c9qpwf+crr3YsRdKRAAjCI3sePkYXS8VRFgTWA3k6A==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA3PR12MB598757.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(1800799024)(366016)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(921020)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102130727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aHNraUVDRUt6MmVROHEwQ0pXT1doUDUvQjNnVWxsS252eHNCbS9iTHZEbDBx?=
 =?utf-8?B?R3RZYTZvZ1g3dnFYSzhKbFZBVWI1MUQvRmZtMEpWejVxOXk5TjAzY3R5ZDRU?=
 =?utf-8?B?Mkp3bW9yUW9iTi9wREFoS1ZEUHRhbG04dXBxREpSbm5OK2ZmZC9ScnVtZ2tF?=
 =?utf-8?B?UEdYYmM5WkJ1cGllelZvY2FKdHg1ZHQySVVqczhmKzJjZTdiN3JDd0lBWWNu?=
 =?utf-8?B?SUsvMlVkZTFrempwais5bmxxeFF6V2YvVjdkc21iNWhqQTRBZVJvOVFORU8r?=
 =?utf-8?B?RmdrN1NFR25WeUMvc2w1bGU2c3Y1WGFtekQ5bXZkN0YxQ1Fvd3Y5ZlRMTHlV?=
 =?utf-8?B?aGxGS2Q1cHpqWW1NQUVNRXd3MDdIbXdOa1NTZzZabGtDTVFtbUFFdy8zM2po?=
 =?utf-8?B?VTk0TCs0NURvTTk3ekVpNWtFNXRVYjZ1ZnNxbnlOL1ZtSlQ3UGhaQVdrVVdn?=
 =?utf-8?B?NXExdXQrc3RWMVdUcTRmYWxQVUk1YWlwSXF2ZkxhSzh1RjVXalZkNEp5RDJZ?=
 =?utf-8?B?aFkxbGtxWHkvT01XdDRXRVVZWHAwNlErOW16RHFhRjhkYWxTUUk0UmFLam4y?=
 =?utf-8?B?dnM0d04wQlFiSzRGYlVrRXlEMEFtNUhKUmtZY3p1U1hYU2ZqQ1Z6dHJrWWVp?=
 =?utf-8?B?R0E5NGF3TVBEV0hPM01JUzU4YnhEUHNIdzdySitKUTZVTE1FUUU0K3k2b1py?=
 =?utf-8?B?d21CU2x4SWJXQkFWVVdyb0U2QmRyK3ZaVk1lUEV1QnJ5QkxEdjAybDEvbkli?=
 =?utf-8?B?aWZLaTdjVXpXYmoySGdqMlVkUmFDYndrbXRqUzRqbi81ZWpRRlpZanQ4UDA1?=
 =?utf-8?B?OHp0bTR0TDdUZjRKWmtnUVladVJic1ZwYnlRaktSZS8rVFBNMDhIQTZ0YUZI?=
 =?utf-8?B?cGFXdXpCRHQ0S01HeXhLa3U5bXV0ODRHcWgwT3o0T3FzZ2pwRVZsdXZFL2tD?=
 =?utf-8?B?cWJndGtVbSt6SHVNYVBjeTNOSkl0QkhQbUNXL3dwT0xwTnR3R3hYZFh6OUZQ?=
 =?utf-8?B?em9vaHlYSkVobmFEZ3JPTHdYQTF3bzRyRUhybFR2dG8wRGtkNm5xZ0g4TkFo?=
 =?utf-8?B?SGJTaFhQeDRDUEtrdmNWZzJqcVdvQ3oyR2ZrbjVXSXdYbmgxNVpTeG9HUzNF?=
 =?utf-8?B?N0gvbElGL2pyRi9mTnR1dWZBQVhMbzFkb2ZyYzhpaU9Uc1VvbVg1MTZKdUJR?=
 =?utf-8?B?SC83K1Ryc1BzdzJxUHdUN2doczdHQnJXRjBLMzVsUkpid0RJU0tLM25NMlVj?=
 =?utf-8?B?UUVyQVA2RWNYREhqSEhMeGNGR1NDUnRtaEZGQXZ5R0JQT3VmK2VRcyt5anVq?=
 =?utf-8?B?aitiK1NFSkp6QXZkZjcwcGJwTTNVYXhGem14MTB1OFNocGNDeFpnY0hNVGo1?=
 =?utf-8?B?SCtCVWhpMmhFaVFDVDJ1RHhxWmViM1ZDLzJLUW5oU3hjTThldFhEdHNPL2xp?=
 =?utf-8?B?dVkzWjZxQXBUbVFoZ2FkNFBnZlI0MXE1bUZNQ21BZXNFNU8wY29ZNndNLzlr?=
 =?utf-8?B?Yy9IdEtBbE1oYWlNdHBSNG5qTkorY1lSbnBaSUxibmlZRDJmanIrSkxwL2h2?=
 =?utf-8?B?Rm4ycmtHeU5URW91Qms5MGtpb1RneGhJTXd5M3BITkpuSGd1RzJLSGNQYzJ5?=
 =?utf-8?B?YXMxL1ptcjExM21qaU5ibkh4WmZuZ2s2Qk1wU2UybUorMkFRV0txTzBkdmxK?=
 =?utf-8?B?bnJhY0RlUHVkNmc5SUdjZ1VXVVo1aTFZK1RER0VWMk1IZTkwdVFoOUFYOTJ6?=
 =?utf-8?B?T3NhcHdrVFpsN1g4a2hWU1ZlZ0R3T2tlVXVTZjc2QSs0K1NZbUtqajc4S3F5?=
 =?utf-8?B?OWZ0UTFyQlE2VmduYVNYMTl4YXA3eDFmM3JVR0phazNNdFBFcHBVdDUvbElK?=
 =?utf-8?B?RnB0U0lnaFExcjlZd0szcGxSV1k4RFltMHk3azRlVlQ0MS85dnVLcnBEdTFz?=
 =?utf-8?B?bW1xcUVqN3FRa0pmUUk2M1p5VFFrVUUzUHJOUnpXc2drZFAyZkJGOTVkN3Fj?=
 =?utf-8?B?QjRjRVpsZnpubFYzeDRHNFVnWWExVGVyTVlqUjA3ZHo0MlM4bDVTVm1NNEtU?=
 =?utf-8?B?TzJFek83bC9PWnh3NlJuYllTNGxuSzEzdXl2TXMydFcxanhvYy9qN3BBZWFr?=
 =?utf-8?B?VDUrUmxxSnZPb0tWendnZ3pkd1RzUkgzS21PRlhxMW1nMkc0VDkwUlJOQysy?=
 =?utf-8?B?Y2Q4ZjZjUnZTdzZRTjk0dW5melZLaUwzejFzVWNJMERtdTN4bFNUQm1ENzlp?=
 =?utf-8?B?UkluZnUwVjhhMW1MWW9oeTcveU0xc2FNMGt6QVE3bHdLeVNZSVNpV0dLdkw1?=
 =?utf-8?B?MlV5dDA4UVBXMnY2cUcvZjhxdFlXS3dOazN3UU1YbXpYVWlQTkFRZz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3967c0dc-6d4b-43d1-4710-08df4f79cc34
X-MS-Exchange-CrossTenant-AuthSource: SA3PR12MB598757.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:07:44.7708
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JMQIBQPAvUaemMoYxfKvDxMQMU7pO5CmiquhHDT0/RYmCZrPyUCwfjyLmAJRor6xdyxJUmMv8xiTLkDiAFFE4w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6721

dma_buf_map_sgt() pins the buffer for static importers of exporters with
a pin callback, calls the exporter, and waits for the buffer's fences on
behalf of static importers. A second way of mapping an attachment is
about to need the same steps around a different middle, so move them
into dma_buf_map_pin(), dma_buf_map_wait() and dma_buf_map_unpin(). No
functional change.

Signed-off-by: Alistair Popple <apopple@nvidia.com>
---
 drivers/dma-buf/dma-buf.c | 69 +++++++++++++++++++++++++++++------------------
 1 file changed, 43 insertions(+), 26 deletions(-)

diff --git a/drivers/dma-buf/dma-buf.c b/drivers/dma-buf/dma-buf.c
index 70058509c397..799be8cad3ca 100644
--- a/drivers/dma-buf/dma-buf.c
+++ b/drivers/dma-buf/dma-buf.c
@@ -1068,6 +1068,40 @@ dma_buf_pin_on_map(struct dma_buf_attachment *attach)
 	       !dma_buf_attachment_is_dynamic(attach);
 }
 
+/* The pin around a static importer's mapping, for exporters that need one */
+static int dma_buf_map_pin(struct dma_buf_attachment *attach)
+{
+	int ret;
+
+	if (!dma_buf_pin_on_map(attach))
+		return 0;
+
+	ret = attach->dmabuf->ops->pin(attach);
+	/*
+	 * Catch exporters making buffers inaccessible even when
+	 * attachments preventing that exist.
+	 */
+	WARN_ON_ONCE(ret == -EBUSY);
+	return ret;
+}
+
+static void dma_buf_map_unpin(struct dma_buf_attachment *attach)
+{
+	if (dma_buf_pin_on_map(attach))
+		attach->dmabuf->ops->unpin(attach);
+}
+
+/* Importers with static attachments don't wait for fences themselves */
+static long dma_buf_map_wait(struct dma_buf_attachment *attach)
+{
+	if (dma_buf_attachment_is_dynamic(attach))
+		return 0;
+
+	return dma_resv_wait_timeout(attach->dmabuf->resv,
+				     DMA_RESV_USAGE_KERNEL, true,
+				     MAX_SCHEDULE_TIMEOUT);
+}
+
 /**
  * DOC: locking convention
  *
@@ -1326,16 +1360,9 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 
 	dma_resv_assert_held(attach->dmabuf->resv);
 
-	if (dma_buf_pin_on_map(attach)) {
-		ret = attach->dmabuf->ops->pin(attach);
-		/*
-		 * Catch exporters making buffers inaccessible even when
-		 * attachments preventing that exist.
-		 */
-		WARN_ON_ONCE(ret == -EBUSY);
-		if (ret)
-			return ERR_PTR(ret);
-	}
+	ret = dma_buf_map_pin(attach);
+	if (ret)
+		return ERR_PTR(ret);
 
 	sg_table = dma_buf_map_sg_table(attach, direction);
 	if (!sg_table)
@@ -1343,16 +1370,10 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 	if (IS_ERR(sg_table))
 		goto error_unpin;
 
-	/*
-	 * Importers with static attachments don't wait for fences.
-	 */
-	if (!dma_buf_attachment_is_dynamic(attach)) {
-		ret = dma_resv_wait_timeout(attach->dmabuf->resv,
-					    DMA_RESV_USAGE_KERNEL, true,
-					    MAX_SCHEDULE_TIMEOUT);
-		if (ret < 0)
-			goto error_unmap;
-	}
+	ret = dma_buf_map_wait(attach);
+	if (ret < 0)
+		goto error_unmap;
+
 	ret = dma_buf_wrap_sg_table(&sg_table);
 	if (ret)
 		goto error_unmap;
@@ -1380,9 +1401,7 @@ struct sg_table *dma_buf_map_sgt(struct dma_buf_attachment *attach,
 	sg_table = ERR_PTR(ret);
 
 error_unpin:
-	if (dma_buf_pin_on_map(attach))
-		attach->dmabuf->ops->unpin(attach);
-
+	dma_buf_map_unpin(attach);
 	return sg_table;
 }
 EXPORT_SYMBOL_NS_GPL(dma_buf_map_sgt, "DMA_BUF");
@@ -1438,9 +1457,7 @@ void dma_buf_unmap_sgt(struct dma_buf_attachment *attach,
 
 	dma_buf_unwrap_sg_table(&sg_table);
 	dma_buf_unmap_sg_table(attach, sg_table, direction);
-
-	if (dma_buf_pin_on_map(attach))
-		attach->dmabuf->ops->unpin(attach);
+	dma_buf_map_unpin(attach);
 }
 EXPORT_SYMBOL_NS_GPL(dma_buf_unmap_sgt, "DMA_BUF");
 

-- 
2.54.0

