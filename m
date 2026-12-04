Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796375413;
	b=CX0CFagvRiOI0R3AncUwNJL3hlsLD/g3Junt/XRiCCZTO0QEmhj3ULXwqzN33kTmPJsW
	 VlmmtLxDzchqGqboD6WwZCqpw1jscu1E1tILue6p+qZxud5UQIzqn3B6VaY9kHR+f9sQu
	 b345yK921WRjxezwHasEhzSo61Cx0D8D/rDyzFsQFlPBWhwujfafCF6nu/cAa3/UabDKr
	 xmS76okee2vdZ1zEDAflXWpykrGapdoCZm0sPA53UFz+fHZGCZyOQruwZjpqe0y5nZZCJ
	 Rqqivq0ICZ+itnlpkKvvcOY/O6vHUnN5PDC4zfYrb3rIZL/bC9igrskT7HOxUzwNG9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=MV80Yv3bpsj3LLWgc+Ny1cTXR9WMXhCWD6hsMfeIqcM=;
	b=KCddy+jOTHnW5Rby6AIEplcVtfqjlGOjoYEaUvaodb4MefYYiMYPqbQbVvI1fV4nGlE1
	 0eMWtvIJiKcAnmrCJyZKrpjoHURadAWuF1XgKnb1fAgjQvqY8GWLbR4eJXUYdFkI5ymlA
	 mS6RIOcVLlzJSbJC+QVfZRrWmkbd3Nt5/7/dSP9AMP50KoodrhG4P0EvX4wOi6gHSpJ+g
	 bVguhs6lOY1kk3Qg587QRbKxEZiMDgV5++OUc07cwiX4t5+Y9MGoiU7Giqv4iH9uCA7cL
	 LtCLS8pGVi2sj+xNKAvsHKEkGN8tTjlYo5urPTa6jSX0kndhCgLcddzerj6L9rXAoUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LgyZ5Q5+;
	arc=fail smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737A7606A322;
	Fri,  4 Dec 2026 09:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737A7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LgyZ5Q5+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796375411; x=1827911411;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=MV80Yv3bpsj3LLWgc+Ny1cTXR9WMXhCWD6hsMfeIqcM=;
  b=LgyZ5Q5+q5OBgad+jRE2pwE40agqk5GbTR47Z5O5XoO83NPl6A8zrODL
   +CX7bojTPKddN0GSgWUx3dThl7mLpB9Dm1F/GqHPfuu2YJJ8d9nCty1r0
   lQ0PiV2uCdDFUpDAk/A7bgIcfWqkTdfwSB9mbgJyEpmbVKsVTLaxU+J+A
   YltN2ygt7Lgedu9U9uy039V8BooovEIDRLoUShm5iEMyvaUezjnzClQg7
   IwZrA6J7G0UG+iKalwU6WPEW5hp3SYTUs6WAilBoS6ulaM9WMe5Q/EnqV
   kH7igQDwo9aRtegvM0gqOdcDIQiibR9JrFVjRDpBXm7Ru5DoN1WawT3jU
   Q==;
X-CSE-ConnectionGUID: 5IpgRtPYTYWMAvXJDUnpUQ==
X-CSE-MsgGUID: ERR+vXpjTyCvf2UXYk/InQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5458133"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5458133"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:10:10 -0800
X-CSE-ConnectionGUID: jKt/hKQ6Q6mZNBhG/JVmSA==
X-CSE-MsgGUID: KFWzOwOeS9yLoJs+vsqslQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14233632"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 01:10:09 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 01:10:09 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 01:10:09 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.39) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 01:10:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=arWcvFgtAyTYFBGujgoubxgHpdBknAV9bewXCa4ogB+W6cr/9+dKHppFYT5zPXi5TisjDIs8APG1iWDheOrrq9PsNYBVUCnk8ksMIsW5nqEq+C26MBH1easFq6HHI63ll0BdX23QvVHpIa6dcYNv9jA/IIcinm+pEvz/v9PNxQrL2NoZYY9erNNrVjRcyhvTlxh2BB3xTsaGg5uuuSLo5o08uV3k6wCAQmU4xA1oOU9N+eLH1MMoKNYPCE/+yeMF7X/tZ0RjNDEvqaeTnffa16yofWQWkfSjIpmqReChQv+0PfDiAQrVfW2j8rcO+0shL7hMJFCnw9ZjvL/LhagEdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n7o5aIvXXuEesQqbvWmBKpUIoOmmtWBEH76GltkFLPo=;
 b=wlV/c4rfldIJw2DlhK4Zjwbi4Ggx0OV24in8BdLESNZh5vu7sAomOkNNG0EGYRGits0iA6lWxFNFU/fMPpXZh5VIC9VZWU3nRamwl+tlrHIsjgZSNTavLHYgZto1fQSdqSrEV9W+kBjzT2FqRWk8GXjF0GelMR848Bc9SvrJHE5p1bAH8xvQ5lHG7PzB2I40QXqFFF5lLPWtlxaiIph4uiDEuj/jK4HKGHFUEDs57Sq+EgmejAHx9drlF4csWP3kdwWdtcWSLv+Hww4w3XT0TAHyhgS8hIik4PszZbsRGk/ZIQLwbNAzsOYpWa3XsQJU52y6pKUpIIL14Q8HIwXsdA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH7PR11MB6332.namprd11.prod.outlook.com (2603:10b6:510:1fc::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 09:10:03 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 09:10:03 +0000
Date: Fri, 4 Dec 2026 01:09:58 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Alistair Popple <apopple@nvidia.com>,
	"Dave Airlie" <airlied@gmail.com>, Sumit Semwal <sumit.semwal@linaro.org>,
	Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
	"Simona Vetter" <simona.vetter@ffwll.ch>, Vivek Kasireddy
	<vivek.kasireddy@intel.com>, Dongwon Kim <dongwon.kim@intel.com>, Kevin Tian
	<kevin.tian@intel.com>, "Xu Yilun" <yilun.xu@linux.intel.com>, Karl
 Mehltretter <kmehltretter@gmail.com>, Baolu Lu <baolu.lu@linux.intel.com>,
	Felix Kuehling <felix.kuehling@amd.com>, Alex Deucher
	<alexander.deucher@amd.com>, <linux-kernel@vger.kernel.org>,
	<dri-devel@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>,
	<amd-gfx@lists.freedesktop.org>, <linux-media@vger.kernel.org>,
	<linaro-mm-sig@lists.linaro.org>, <linux-rdma@vger.kernel.org>,
	<iommu@lists.linux.dev>, Keith Busch <kbusch@kernel.org>, Jens Axboe
	<axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, Sagi Grimberg
	<sagi@grimberg.me>, <linux-nvme@lists.infradead.org>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Mina Almasry <almasrymina@google.com>,
	<netdev@vger.kernel.org>, Alexey Kardashevskiy <aik@amd.com>,
	<zhipingz@meta.com>, <treding@nvidia.com>, <jhubbard@nvidia.com>,
	<chaitanyak@nvidia.com>, Leon Romanovsky <leon@kernel.org>
Subject: Re: [PATCH v3 03/24] dma-buf: Add the SGT DMA mapping type
Message-ID: <axKDZhWtBYRzXJ1P@gsse-cloud1.jf.intel.com>
References: <aw5yDFk2u_bzMZD8@nvdebian.thelocal>
 <20f5fb10-b71a-40f9-bbb2-f99b4002bf08@amd.com>
 <aw6MunWRlt-_MIke@nvdebian.thelocal>
 <53a32383-4cf6-42ac-bbd5-476e69a3be5f@amd.com>
 <CAPM=9txYvRT=bdSk5D56W9Wu5+UnfcGz-8Msj+wOns-XNXw1Ww@mail.gmail.com>
 <20261202013043.GC351887@ziepe.ca>
 <CAPM=9tzBhoM0cdGVZ-d1T8Dgxtmh6K-zXGLqz9JcswXtQ66EDQ@mail.gmail.com>
 <aw-FM7FiJvl3R0El@nvdebian.thelocal>
 <20261202132810.GE351887@ziepe.ca>
 <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bc502015-2ed3-4093-b52f-d16973cd53fa@amd.com>
X-ClientProxiedBy: PH7P223CA0002.NAMP223.PROD.OUTLOOK.COM
 (2603:10b6:510:338::28) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH7PR11MB6332:EE_
X-MS-Office365-Filtering-Correlation-Id: be14624a-514a-43b8-848b-08df51e661b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|23010399003|366016|22082099003|56012099006|261102123227099003|261026121527099003|261021121427099003|261028144727099003|261022105027099003|10067099003|261026140227099003|261102130727099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: cnOJL0FQp+Vy3hkgkLxF2fEVuldnwFrVrS/pXvYY3u5TcX8hvR9P/1quHWIWdzxNtcQgSKGwYXngKPDPSKfYyonYRtZ8F09hDlkK8gUKbD7K4mvDp725IgLfUOaDegXCDzh93vO95iK4mp9iB9+n5N+lvpDz5oKEMLoJJZ7doW+7bs8d1m/ULYEzPKDGV3ak8VGggDZcbuIEByqGanvKU2F9gXhEps3nfxPZ1469IfQ5u0BHzFDRiYoSKa9Cj78z42t7czJlzmPEOvQ5nFcVttsaMwZBuGfhj4XevPch+sK8hdzpOEPzTst4gxvqD0J+NFSEcgtei13uegTET+Em9aIOjM1M/YoNM3cpjLeW7ba4+RzOOUOPNFJZwA8EANcCK5mc6w+jLno7p+WOaV7mfOS53zC2RbOw7xtGNf5Lm9FLiAgcqcOomW5EnqITV6U8rYvi3baBB+Nx+nAu8s4Lt62rORCdcecE4JsQkEq/+1K2KCykNdiIeWKyeQQpA1Y2yUumHQbnaCoJ/5LkE/ZCzfcjfxbMUwsCJgfsH1txGeMsHRoCTw4VAHBYJz0wqhQBW21JV2iNXDHZ3DzDsFaiBmxjhWrceuHXg55uOpb5RQCxvAGWp7bqK2eCcTAGKG56hDQ3v/ygP7ZYNyvEM+4yqIUDhl/CfJ6bTy5lNjNPZTs=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(23010399003)(366016)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261022105027099003)(10067099003)(261026140227099003)(261102130727099003)(18002099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?C18EbJMtuK9SCZzaJzesLVVHJjhoux1q1m5w2RkcC8HoBtN8sD3PyR0hJO?=
 =?iso-8859-1?Q?YlmbEij0S3SYvWwodFZ4S5HC8WIBdHgRc0+V4dGMkqeYDN6pnrjHZrVvPv?=
 =?iso-8859-1?Q?qJyPjHUdI3cFMeKljDLvp+zM/DbKU9wua8VdKuCNno1zLwtk6NXKcHP5P+?=
 =?iso-8859-1?Q?KQpPganh40J8GjS0F7sv79Sb2gDt4J+oufjZwE4sa9yvMpju7bZqH37CZj?=
 =?iso-8859-1?Q?2NKT2L4w4IlW0kEbuyqbRfXp5QOff4zB+CCcEoOZSlG3XpLE01f+y7Emxh?=
 =?iso-8859-1?Q?X2L6cTnjKARmFycdCGjeicOv4TFtay5IJWmj8jVjqU9RRij1NwwkWqX7Ma?=
 =?iso-8859-1?Q?3H2n4R+HnPGucWbGK5nN6gb94lP1RT5OmmRpKAvwwRW7tF4VUKG7I7zFNE?=
 =?iso-8859-1?Q?tOFTtXLIR9bkUvSmcG1CgrNL0P5/HGEithwmSAT/NRe+bHWkM1mg+zKciz?=
 =?iso-8859-1?Q?OMu59y9P/93JuDUkLOeblv2C3QyuNhQoXD6jusvyPDj0tyNbjG3KV/nGAk?=
 =?iso-8859-1?Q?pZmYmKHa/IJQ0Upzwpk8I2pdcb+omsTm4CP/xWAMhMuAyfAZAqTjhYgthw?=
 =?iso-8859-1?Q?JaxVmzsapDvHNBWFyTVfHPlXHn3ovlOQpo+AHkoyP6J2Ou2iC0UI8FK/K0?=
 =?iso-8859-1?Q?EMWXO82OfjyN22VcBRzJH+kfGJF7jWiDIrjQspZfms5OcvnPhzxvKKzLah?=
 =?iso-8859-1?Q?uNlUErUS1RVhDxl7WhNC6XoSISxwfZOHnY2yYFcSBscIJUtFK3KcmC/bR6?=
 =?iso-8859-1?Q?gXkT6Xild6+6j2h0SQK3wL6OiaPOF6IgbOv50sdr+oYR5Ftszo7ERwpik7?=
 =?iso-8859-1?Q?x1rZojX6KH53XBa783+bitDABf57h5nVTdgv64hp1dzjq68L1uQmHnSiI9?=
 =?iso-8859-1?Q?7PXQVtpYqt/EkrkL4eUQ2gQA4+rbimB2QrtfCqmPmlE8QU6uBPCNRO8V/v?=
 =?iso-8859-1?Q?+khAbqhWG2TOdGCz/fRCWhAj3C+Pxuk9s8h3iFY/cZt1PBOtY55Q6fRHpD?=
 =?iso-8859-1?Q?gsG7HUgQGpdyvBmTIk2x81RoRXhrT001bcH1pJH9/OQxZXBfxkMa8CjDIw?=
 =?iso-8859-1?Q?ItaR2G0sYaGAU4gwdPw3b6yHmj32UB/a41iwdsMmO1I69qwIrCBhG22Stl?=
 =?iso-8859-1?Q?mDwu76/GfxyGEFQTcUp1KgQge+ztD38nSGEV4O62VvQ/ucccvpFz5iP1fw?=
 =?iso-8859-1?Q?viYcbkLJatVhNpBDaZPA6b629ls+dtIjOdAOIKJURlcRZxuXwjnUq/+rw9?=
 =?iso-8859-1?Q?MME7d3UxHo4mOC3+zKiNmxkDuoNnvpiqWpA+PDuAqdqyrAzKg9sw5S++50?=
 =?iso-8859-1?Q?+/sTANmwPgMnj8NJLtJJWb74DxSb8RlPmXP32aRGXe5D/vFUPr/E09PVWz?=
 =?iso-8859-1?Q?94WyXBBcYzFFt9QX7YVPjEvT9vR++TPtqVrXCDccOjLzWCNPacwbSRrBh1?=
 =?iso-8859-1?Q?EvI1yEtBD8weAxr2Mj5P2lciI9rAZFLyDQAkkzL9lUhzEseGvdKLnN1aao?=
 =?iso-8859-1?Q?wom7uuqfCYZ8GofMR6puBGThJQnErbvpVyOWqQuXDHiKKJr6pka1samouu?=
 =?iso-8859-1?Q?++pz8l0qpSbw2YDOCOSB+qYdTGA6F358PZrpoQBD3O3iyhoB3vvZV2M2U0?=
 =?iso-8859-1?Q?VWP/NLOrY6DDz+fSMs10I9kh5ctXXvxguuwRmYxTrN4bdabiZqLYhw4ZDV?=
 =?iso-8859-1?Q?gYHLirkVotyTmBy2DDmERZ60QD9VZO0VC4NPuFA1aAE8xWAqK0zLd/6CQv?=
 =?iso-8859-1?Q?8Q/YjTgj4QZGLLiY5AhPTVFmPh+By3bkdWDnKXIsnIEjv2C3kuAXit7Ow2?=
 =?iso-8859-1?Q?VkrKpqAQBnm8QMYrKodKFoDklGLsDzU=3D?=
X-Exchange-RoutingPolicyChecked: NfprGyJwoTgprVuL4ZtM0DSqjyu5RGh/mYmZxxuesFfhecUeYmg7dCvqAP2jeOElVsNzf9nVGG/5d0R6lB0zGe5rPBPsCV8wbO2Y12nfWqnf9XryTZ1/dAJJQLjpfqa9HQA/O6nZgvunmKjL2+IBmjMBMFuhdtx3bJjctC3tMtBCiVd66149fEkcdlS1kg/QzoLRha1CEczuXE2VZzYUoXRzKq5CP9PBdbiZEJok+H9V+tZ5SDaN3bO9GAI/TQXYwGeTYw5U9D8dEaazbZsFJrpDZU+wbPrKalVkaTt4fQkqVQ/cwh+92V/E6xSGD12+kC9vRROB3Y4+mT+3fv4vgw==
X-MS-Exchange-CrossTenant-Network-Message-Id: be14624a-514a-43b8-848b-08df51e661b8
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:10:03.6004
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: S2XubI26wqszU8knd7ZYG1HFRSNllJjl8ohBnQNzyO5knzCV+RrS4mvgHsmbUlCpql/qlR+4F31DMkIzfNjc0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6332
X-OriginatorOrg: intel.com

On Wed, Dec 02, 2026 at 02:47:54PM +0100, Christian König wrote:
> On 12/2/26 14:28, Jason Gunthorpe wrote:
> > On Wed, Dec 02, 2026 at 02:54:07PM +1100, Alistair Popple wrote:
> > 
> >> So what I'm hearing is that the exporter should be unmapping as a defense
> >> against bad importers. I can definitely understand why that might be useful,
> >> especially as some kind of debug thing, but I don't think we should be basing
> >> the whole API design around the concept we can't trust importer to implement the
> >> contract correctly. Especially as that defense might not actually exist in a lot
> >> of cases anyway (eg. IOMMU disabled), in which case you have no choice but to
> >> trust the importer got things right.
> > 
> > +1
> > 
> >> I also sense there might be a deeper belief that the mapping of a resource
> >> (ie. the IOVA) is something owned by the resource rather than the user of that
> >> resource. 
> > 
> > Well, this would be wrong. The IOVA is owned by the DMA API, the DMA
> > API is owned by its bound driver. In the kernel it is *never* owned by
> > the memory object being mapped by it.
> 
> Yeah I think that pretty much nailed the disagreement.
> 
> IOMMU was invented in the first place because both HW as well as it's SW driver is not trustworthy.
> 
> So for system memory the IOVA should be owned by the core memory management and not the SW driver who wants to use it.
> 
> The same is true for P2P mappings where the exporter who provides the backing store should handle the lifetime of the IOVA for an importer.
> 
> Letting the importer manage the lifetime is like putting the fox in charge of the henhouse and IOMMU pretty much looses its purpose.
> 

Yes, but that isn't how it works when exporting hands off a physical
address. For example, this is how scale-up fabrics operate unless you
want translation on fabric ingress, a TLB miss, and network
backpressure, none of which is desirable.

In the case of a physical address, the exporter literally cannot revoke
it unless the importer behaves according to our cross-driver contract.

Given that, I'm really unsure what this entire thread has devolved
into - I don't have solution but I will say: 

The repeated "I'll nack this" responses, are beyond disappointing and,
in my opinion, not how a reasonable maintainer should behave.

Matt

> Christian.
> 
> > 
> > Jason
> 
