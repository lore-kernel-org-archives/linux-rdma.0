Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797817018;
	b=I6BblnaZBaAG75vxnqZp8BCFpWu7Y9NGi67dxSHByc1905iUvwNlhVPIXklAw5lsnqUc
	 vtMM9gfi7a0KzihnlS+jXew2J9qz5LDqzdUZ0q9ASyPL6tTivtiolaUFbJYKr1a7a6rAr
	 IbpCX7SYrCFtKFzgjynRSAcJG3l7a+Y1E+3ZoRNmaMIMvBKnuWdcp5VDCGN9GnrB+TJs3
	 YV8IXVX5S/Ew4Ivg1PyooV+2K5XBvtZHN87wOGG20hp5xvIWAzrlYFC8J12bB0gAwxmib
	 bn3jNfGKZumkvA8HiA4vri175cC8DYuznj36P+hZaIRFC4W596iFELEG2H9OeQ+ksQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817018;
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
	bh=MSPgmKM4NRMi+PFGaJSx2vMTnIsIOlXPtbr1dISGg/4=;
	b=KoYlcu5y+uFzDJm/A+uRjMozLYb/vIjsg2SpGUILUNIfz9k8op8Krsbtf78jxD6V7jiQ
	 TkTQD977OFSllT7r/WFcv1MZl/gCc/GAFHEiwP3dD0uWcR6iv2rEOLDyapI1Y2osTDc9J
	 y0VJtdjfkykJt+hCOqlY7XkFo/7DWJwbeRYTbf78wy+5YFyEOZAWBJ0FRcG5WMlH5njW4
	 JvLEoaz5/8cskhE7AZHL7izKotldVg2WvEM0xCC2ll1wldWnv78qa5ld0n3u7PAklLacO
	 X5H6Og36sTRgjZJiMZWXEZj3rPUy8D6fg+24cwoQzPb+/S6ObrMbQy6bPrwkwFwUzBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pgNlEj1A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.62
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010062.outbound.protection.outlook.com [52.101.61.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1588B606A31A;
	Mon, 21 Dec 2026 01:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1588B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pgNlEj1A
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QIo8n46RyZp7DGwSuMi2R+kyapi57Z+svux3tEa85NChgvFAD5uYZUcBvKbGzlb8DXtD3ZnmpsVvh5O7qVwA946Vr7eee6sTYzcsvLyhj0I9itnrnSPm4u2bAy/+0vFMH83PJHPZIGVTsOg0isbgUxpzdp/sH1MMPXUF0fEeqTl4VShc+pOgStLClj8lHfbdwmvPxMklOGEae0iyZN2+jrScisScPwcqDCv6T35Ov1RUl59IKxs8+SvkwFm3alq2IkQsvtrszlwN7mR/E455iYIVVOxd0lVY+aQuQSt1Ab5DCae1KLArZEdWqPRT5p2n+uAkoQwVcDP2/aYA7uhUsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MSPgmKM4NRMi+PFGaJSx2vMTnIsIOlXPtbr1dISGg/4=;
 b=UcoGJnQWPb6d8/DzE/hpqnbd3BARMK+1OBmxiwJUq2f5O/X8Dsk1oYQ4i5zQl35BFDLPS5Ls7OvXadjPW8XROJoq9tr/pgxoYBWgoETPG5uB6hb6a7ZjBlWvOOh48JX01HOnhSKlcgWmLIF3YdXHYVcTiQNb147QBJy54AfdIbbwoqUyaOxfIKrr9LMSPLq0Qq6KxP+k0RMhghA3bqtrpkoCmwttJJ3U/kpEUe0Caak5KUJ2qWaZRoCmPpIa2HhGmQtzgFUVKRDSvbDD00g8KIjOQWtgE6fMQli887zDS944/th2eGdEb4BMlxxHC9ACU8+3PYdf/9XF3y4FUvqfpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MSPgmKM4NRMi+PFGaJSx2vMTnIsIOlXPtbr1dISGg/4=;
 b=pgNlEj1AyesqkaPXWZgFLfruH4c1KrlW7xif71ElAOKnr3yS79pFK7GGpyZDxJuCR8BpHJtewGdduMo8/SxkSiCL9Tu6YNTkVkvGYH6wHKPiI619sFbUR0V1J8PW9xn96VI5Htwa6lCj+CgRHw6VMDDASZ+iS0rNYFIxWxmoMIXXOfCJLoaCLOWr+QpKzs03K8Nzde0eyJO9MnTnh4CdK6DqV4KkZ5ZRKIlLP62w4SoXCIhcAra5u2TIwKw1FN16Z67YJ9UhnpPOT110ssNrVE2hPjTVMjZDO32FlrJrRgkmVHtLZ4t4kWtDJhKIq0hxqfGzu+iBpsEon9NGJO+48Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21) by MW4PR12MB7336.namprd12.prod.outlook.com
 (2603:10b6:303:21a::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 01:36:54 +0000
Received: from SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761]) by SAVPR12MB999143.namprd12.prod.outlook.com
 ([fe80::219e:6553:2ec0:3761%2]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 01:36:53 +0000
Message-ID: <afb00ca9-8e37-4b21-9b74-5df9d4d9bc11@nvidia.com>
Date: Mon, 21 Dec 2026 09:36:45 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/mlx5e: save NIC TC table error before unlock
To: Junlin Li <junlin_0118@163.com>, Saeed Mahameed <saeedm@nvidia.com>,
 Tariq Toukan <tariqt@nvidia.com>, Mark Bloch <mbloch@nvidia.com>,
 Leon Romanovsky <leon@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261220093510.183504-1-junlin_0118@163.com>
Content-Language: en-US
From: Jianbo Liu <jianbol@nvidia.com>
In-Reply-To: <20261220093510.183504-1-junlin_0118@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SI2PR02CA0053.apcprd02.prod.outlook.com
 (2603:1096:4:196::16) To SAVPR12MB999143.namprd12.prod.outlook.com
 (2603:10b6:806:4e5::21)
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
X-MS-TrafficTypeDiagnostic: SAVPR12MB999143:EE_|MW4PR12MB7336:EE_
X-MS-Office365-Filtering-Correlation-Id: 4f842cda-ff12-46f8-7955-08df5f02e450
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|11063799006|56012099006|921020|22082099003|18002099003|10067099003|261021135927099003|261021121427099003|261022105027099003|261021123027099003|261009223027099003|261028144727099003|261026140227099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	uFM9cfWrfN0tU7Yv3407rU1QihEDnJOjVtrgEJADsYmO2uEaRnmvhc8GaofZtlfO07ExnKb+EfT+ikfmlfDDmsl4FWIM3I22qm2xHDiWPhrFe1zxNgVasMJOc15Qv1JIkArN1R3/WAHz3e90BYrVYk9dFuxYx/F2BwCTsBIMk8MfbOp06QgQYJE/MHYbj4v+NRNCawfb3iXBZGpuZ4/Z/mJd3O6ZTc4Zsrd6uix+TTgXIJRkdJeIas8Sg5tb2SxA0zJfA7hzjBoXtj+O2gUjRfRGuN1Y4BD12VvKSc4Fy6TWBpbF/y/woWwVU7aI0oT8gP+m887mvjaBcGEvxfYAOojOvgy85jyU16DzB9x+usTriFlB4hEY/yy07ZrxXuqvCjecjOl7iR39eVE3lDZlnKQNZM+FJCFm4rpsa3qx+sfgT8BOYAsHAM4baERZK1h1blwhd6WwdYyU40iiuvUDzeOtvHKVs1KeaM2mJIa24AAJ5mcQrmgXyrMujBqDXBXV0S/dXDDUYQgGuwh0cL/I3QqZ+hLihTI/m550A/FkCWipDCbTwpf+etQ39V5pGt0goKh9+QruU2CP5AAAYrq21kS2HHz7q1lganqXP2+WGyCoKfNBUYvbVdF6vy/YT53BjdMglgOhSGMpIyOga+MOP3FTdDj4AGIVPOcML2rRDg5/8DZIwNtjbJQxqY3ENdp94jiN4WyGxiYUf7+lPLu/yA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SAVPR12MB999143.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(921020)(22082099003)(18002099003)(10067099003)(261021135927099003)(261021121427099003)(261022105027099003)(261021123027099003)(261009223027099003)(261028144727099003)(261026140227099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RXF2VGFoenhZV3NsM3Z1MW9xcXV1SXhwSFhvS3VQdHk1SG9vdnJsTTR2eDZj?=
 =?utf-8?B?aVU2VWN4aXZ0M2FKaUNVLzZhNEVuaE51UHZvQXY1L0M5dk0vWFAvcHFPblF5?=
 =?utf-8?B?Um9qWjl1OS84dS9XUDFmUEt6MDY1NUx5aFdJeEU1TVBCaXFqeVZySU5FNnd3?=
 =?utf-8?B?aDJIRW1xaHdnS0ZLTTRBbFFpMGNKRE1HVXJoM1NBa29EbW80TzJVVTUvL0Y0?=
 =?utf-8?B?T3lzdU1sWlNEenpOOHl4SUZKMzdCeDhScFJoMHdqMktMS2hUcTl0QStKQi9L?=
 =?utf-8?B?Q0RMbGc2OXRkQjV2Z0JaaFZPWHN3eitKbW1icUJBQ0wyWGFuQ2t4ZEsvM0tF?=
 =?utf-8?B?SThKMTRoTFFFL05vbmdJL2k4REptUk5uV0I0amVKZlNoL21TdUdud0NmUVNZ?=
 =?utf-8?B?ZUs2d3MzUDJXQTVvNmVBcmp5Z2luM0lNS3pibGVRa1p4R3pZNTFQMmhIcEY0?=
 =?utf-8?B?VzRCMkIzVWlIM1NYZHBiK2x0RmR6SjBWbnJrU1BuMDh4VjhEeEFUQ0ovVU9l?=
 =?utf-8?B?OGpMRGFWVFJKd09zbUt1M2ZWZjVtU3JlMFFpRHkyclYrMjhUNzE5QmxpVFky?=
 =?utf-8?B?dThJQW9pNU5NaG5yaFExQUg2dGhOSWdtOUtTMXIyOWIvTkk5Z2hDdHZKWkFW?=
 =?utf-8?B?NmNJQnBBTDlNQjNoQnhscnJ1U1E5MHF0MTBVNEFwT1BrNEhUMU1kUmd2Z0Ju?=
 =?utf-8?B?VSsvUnM2elN5RzJZUnhINnBJKzQ4OEVmYUdkRFF2TklJR1NzblpQcE5UczAw?=
 =?utf-8?B?MnVGeG5mZDVKeHl2QmIxT2d6bHNCSGxGTVEyemlCYVlpMEtkZXpGaVRQUEVp?=
 =?utf-8?B?WWxlRHdkUjNReEJTQmo4VmF0K0E2cVozMldQVW1uQWNpeWZyY2E4WHdnMHhl?=
 =?utf-8?B?TU5jek5uZHBTRFlqNGgveVRETjRVenFLcVMrYzJKZVBRYnVpTG5uaUt0OTl0?=
 =?utf-8?B?SWhQc3lkY3NKbkhwV0dtM25TRDRVZlpqMnZUMmRYVkRPV2RJK1l0YVZrMUNl?=
 =?utf-8?B?a1pjSTFCMWF6WC96M3hBZWs5MWY5ME83cm1EanN0cXdBYTBMMllabnlZQ0pz?=
 =?utf-8?B?V3lKUDFOWU1JWFZxZCttczNhcmFabG1GZnVYRk1ldk1yY0drUGZQNnVNZktt?=
 =?utf-8?B?N09jOUpDU25STDdlemZRUGErdW5yVUpicEtKcWJOZmg4MEluSW1FYVVSU0dE?=
 =?utf-8?B?TGJwU2tUU1N3YXhXTXlZSmRxbVpNR0NRY0oyK3dKOXRkVW54MUYzd1RQRlBx?=
 =?utf-8?B?a2VxNGxFYy9WRURXUG54amttQm1DVkZTbkdpSnU0VDArU2FQYmxSV0w1Mkov?=
 =?utf-8?B?UHlTeTdIYXVmYnZSVGExREx0c21kcU1oSFpKQ2ZmaXdvZkJlTzJWU0R0SlRa?=
 =?utf-8?B?dkdwR3NZU2RUelUxMWlGWWNCbXNrRUZ1cFFxMldKT1U1bUhyaGtrbm1oZHlq?=
 =?utf-8?B?UktvdExNTUNTR0tGNUsxazBpZUlBYWk1ZHZuOG5mRnYxdlhlaHdTb2VJOElu?=
 =?utf-8?B?TW9lVnhKajVqS0pVM2JPaWd3a2ZkaUNxMm16Z2RmR2JkMnp6N1Nwa1owdEJC?=
 =?utf-8?B?dTR0dkQvaUwzRzVFckVURFdLRFZNVVNILzRFZ0g5S2xFYU8wd1JnK1k0enQ1?=
 =?utf-8?B?Q1dBRXhJOTdqaXBFSTRVWEhpbGJlZlU3YVZiYlZ3WGJ3dHB4eVlzN05tMFV0?=
 =?utf-8?B?cGo3NUhadmFWQVVMeHJQaU5MWThDQ2w1YWhIMkw3NkZCWHkwbWpsenMrNXdh?=
 =?utf-8?B?b1FiVEFjNHVCMGhtUlhreGlKd0dJR3VLY0VJM25yWTU1U2xKN3hJRWJmQ1RV?=
 =?utf-8?B?a000WEhmcHNuWkNnUGoreHhMdXNCNVhWT3h6aWtZclFqQ1poR0NSNy9mTEtq?=
 =?utf-8?B?RWs2WjduUmxPeVFrOEd0bTA4bWIxd0laRVFWQU5IbUZFWklPWXU2d3hJUGtX?=
 =?utf-8?B?eElDbFZQL0JNNE1EZXUvcWxwVThYby9OanV3OHZCME9nOEtmRzZ3RFRZZEdw?=
 =?utf-8?B?OXpmRzZxaTFJelRZYm9DUXdUK2ZYbWQ2UGtrU29MU1p6WkRhQng4Ni9WUm9B?=
 =?utf-8?B?RmdjaU1Yall4STFMcWg5dFU4Sjc1MU45ZzZ6RlluVkFlRDk0M3puTlpOWUg3?=
 =?utf-8?B?ZGNFYWI2azhhb3dmakYydERac3M4cFV3cGpIbTFBUDFvNzJ0YWZGYmpCY0h5?=
 =?utf-8?B?SE5qWGhYT3VMamJycjJ2QXlRc28rR3VSK05mcndHUEVjc3UwSU5ZNFlZK1Zp?=
 =?utf-8?B?TmFuOU1VMEg5YjVRRWRUdEkwaGl4MEFiLzJMUDk2SkNNM1V0UDlLeUN3dUpx?=
 =?utf-8?B?OHI0MFpTaTV2V3FPN1haZ2hFWDhHM0pJZEMxN3JpNmcvY1NtNjZRdz09?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f842cda-ff12-46f8-7955-08df5f02e450
X-MS-Exchange-CrossTenant-AuthSource: SAVPR12MB999143.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 01:36:53.8020
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 70sOo01PKAxpEw8O4Z6E2M+b7aEsO3yw0zHe48d5MwyHJMzLdKpzJjmHYfr3w6P+5LZwWoznZzwBVrAzVVfNDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7336



On 12/20/2026 5:35 PM, Junlin Li wrote:
> mlx5e_add_offloaded_nic_rule() creates the NIC TC root table while
> holding tc->t_lock. If creation fails, it drops the lock and then
> reads tc->t again to form the error return. mlx5e_setup_tc() sets
> unlocked_driver_cb, and tc_setup_cb_add() skips rtnl_lock() when
> lockeddevcnt is zero, so flower replace can run concurrently. A
> second add can replace the saved error pointer with a valid table,
> and the failed caller then returns that table pointer as a rule
> handle.
> 
> Save ERR_CAST(tc->t) before mutex_unlock() and return that value.
> 
> Fixes: b6fac0b46a1a ("net/mlx5e: Protect tc flow table with mutex")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
> Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
> not tested on real hardware.
> 
>   drivers/net/ethernet/mellanox/mlx5/core/en_tc.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> index 1d35c97aea0b..27641a6dded0 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> @@ -1301,10 +1301,10 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *priv,
>   			mlx5_chains_get_table(nic_chains, 0, 1, MLX5E_TC_FT_LEVEL);
>   
>   		if (IS_ERR(tc->t)) {
> +			rule = ERR_CAST(tc->t);
>   			mutex_unlock(&tc->t_lock);
>   			netdev_err(priv->netdev,
>   				   "Failed to create tc offload table\n");
> -			rule = ERR_CAST(tc->t);
>   			goto err_ft_get;
>   		}
>   	}
> base-commit: a970e67a3d506df5cde346100bfa6a81ff32ca72
> 
> 

Thanks for the patch.

Two nits on the commit message.

- It would be helpful to spell out the impact. The flow is
   incorrectly marked as offloaded, and deleting it could cause
   a kernel crash.

- Please move the discovery and testing information above the
   Fixes tag so that it is preserved in the commit message.

No need to respin just for these nits.

Otherwise, looks good to me.

Reviewed-by: Jianbo Liu <jianbol@nvidia.com>

