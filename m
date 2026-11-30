Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796050078;
	b=xmVERLGwl/OwSsL064r8povdqw47PzsQKKGv2UYIigXh3KhZLRUncaAWkd1A8NWLbvpy
	 fzG1yBYj+KvTEihL9vTzxrcIRHBG17PYHxx5lnh0XgdOdl/mQGFXf/gck/N3VZaeikq2X
	 Y6GGvAJGcjSjfXyYazj5sTHK/FcHpr0LpVSo1fFzwvAp+RZY3Rcx0awTnQT2BBwp8Gkka
	 DGUoKhDVftq+j/st8x3WS/6cio+i20pCO9u8PCa+TGK9ZQgNWRXFA7yyQq0/1BHVWnK7o
	 jGxrIrTvwaUZpOkTE1c1noAZMPsVhI14S0uPAb0bA0YjmwADFL3icnVY9W0mvgSa0sA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050078;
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
	bh=2yX2Vsn7+Or9kzzi/on8Z9MJdVVdpNZO9SUl8WNjKCQ=;
	b=suMLYa9uAO3Foi0yz3v9uiyQoolnBKVpIx0GcSnvWgYnrG/00hB6kZtwoIF/sNNsYMsw
	 y2liZE9ctfwqSg2YTJPCy3aOjI/488uU2iFkLtQt57IkB8ajMYGYuNWnEdDEooylydKwD
	 0HVhOvIzacXyt1GVbTReNPLOZs3Flxss3RaOHJyQI9/ePunLX6xLIbq0gact4zRAeN0mw
	 txnCcqdNTC7epUKUiLZFtJYm99XBLV6bFfZq0Ypd/hmneMFDtMIDTkrmVgOdN9Bs20+9/
	 avvdIoZ2kRay0pT/DMpWtOZma4vF3/8WGLiTr1PmV2mW89ae9ncpDVv9/vF0Bdp0n5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FkGPg8Ba;
	arc=fail smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D22606A31C;
	Mon, 30 Nov 2026 14:47:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80D22606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FkGPg8Ba
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796050078; x=1827586078;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=2yX2Vsn7+Or9kzzi/on8Z9MJdVVdpNZO9SUl8WNjKCQ=;
  b=FkGPg8Ba7ax6WlrTXXLqNdFcriZgg0iYBaS9qDQIon33PFyP9UUsxk7C
   QGEWfbZtxg8Xdr+9VdoBm+4x4iUXWXWS8DCf1d7TK1uue77zuIQioZqDR
   gsu190HZwJsnxSa6T3nYtKesqfwzy6GSyyOSe+xQEaFfd/+WZOIcbODjB
   3bmgO2MBRcMHi/WALYerLd1w/b6Y7ylhsOsCG9FKiS/TDA4Y7SJVdBOEe
   m6iWHuvTW9YBoFgK5T9NTAkNpVCxF0mwIjEKcaxh2bQMRH+7wXE00QT9Q
   DW8OviFUJAgrq1DVFmo3IgCpKlLaNXKKuAbL4KkTUtAUZqYi+c9R7k8/V
   g==;
X-CSE-ConnectionGUID: mIVvu3KsQ/isvbYAgmJKvg==
X-CSE-MsgGUID: eEVad+njQpiRWlU7w0MSqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4789972"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4789972"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:47:53 -0800
X-CSE-ConnectionGUID: JbehTVUtQb2HPGEUODu0dw==
X-CSE-MsgGUID: Com/omBOQ7WXvWGaTDSyKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12842784"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
  by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:47:52 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:47:52 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 06:47:52 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.52) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 06:47:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dNEWEp2Mr9Nxgmyf6bMmgEr2p21yew95BcZj9aHDH3HWIl1McP8MxKXHVuB2dOCNS9Rv8KpIqEnVOp9or4QkHxfSNJZqJKmTQCA1xNmbV3K+341A7oHSuyrbkSKrNyDz9vQ33dE/trsPXG4n/vYYIvYSPGxAsG/13CM1Ewk7E4UJcqftrOImRZC3krr8i9kj2cT6iWvOEAOo8825ZM6BhYJprwp2pRhWUd38+2dayMcw0oXXiKcxR/OotlscnT0DnIobXgwP5HQZlZV/snrpJEnavBda29/wOuPks/q/aIL/l1iwdWUU9+/Fv8doTFgTPfpCe5OP5inrGkckM199UA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9ypBYlaA6sEZ2+w3ZoVvLLATLekDHoHKLTB8+u3qpXE=;
 b=qa8CfOgqMKfaG5IOE3k7rbmLYni+McZt7t2PjLGlPm67bOBT25k71Z74Xr28taAXXtp2IUPoTcApr3IoUvt9FjCVK32AxDc+63b+qeUKukYA+t6pa9dp2XKSXaZGzCHiD1OKgjvvVDAaKec3QGS0iTAhJjeZOnjXFQj4NPcW/Uo7dtH3k4XV9CAlGAXOt+DGOD+rAFHyL8LuJ/kWWHzQNNHS4U5+y9YAH3ddh5lem1qmrNuz+TF4ltQuHCWaxNvHORNUit8C2kTHstH01TaBGF6gLmwzdn9eh11osobqWedacrGuEOssIXmph2rupbJe4F99L5YhoII0v9HCRgUGqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13) by PH7PR11MB6548.namprd11.prod.outlook.com
 (2603:10b6:510:210::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:47:35 +0000
Received: from LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de]) by LV2PR11MB868673.namprd11.prod.outlook.com
 ([fe80::5bfd:6afe:a9db:b7de%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 14:47:35 +0000
Date: Mon, 30 Nov 2026 15:47:14 +0100
From: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
To: =?iso-8859-1?Q?Bj=F6rn_T=F6pel?= <bjorn@kernel.org>
CC: Magnus Karlsson <magnus.karlsson@intel.com>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn
	<andrew+netdev@lunn.ch>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
	<daniel@iogearbox.net>, Jesper Dangaard Brouer <hawk@kernel.org>, "John
 Fastabend" <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi
	<memxor@gmail.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	"Alexander Duyck" <alexanderduyck@fb.com>, Saeed Mahameed
	<saeedm@nvidia.com>, "Tariq Toukan" <tariqt@nvidia.com>, Mark Bloch
	<mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Michael Chan
	<michael.chan@broadcom.com>, Pavan Chebbi <pavan.chebbi@broadcom.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>,
	<bpf@vger.kernel.org>, <netdev@vger.kernel.org>, "Stuart Clark"
	<stuclar@meta.com>, Stanislav Fomichev <sdf@fomichev.me>, Simon Horman
	<horms@kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, Mina Almasry
	<almasrymina@google.com>, Song Liu <song@kernel.org>, Yonghong Song
	<yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
	<emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, Randy Dunlap
	<rdunlap@infradead.org>, <kernel-team@meta.com>, Dimitri Daskalakis
	<dimitri.daskalakis1@gmail.com>, Bobby Eshleman <bobbyeshleman@meta.com>,
	Mohsin Bashir <mohsin.bashr@gmail.com>, Kees Cook <kees@kernel.org>, "Breno
 Leitao" <leitao@debian.org>, Maxime Chevallier
	<maxime.chevallier@bootlin.com>, Tao Cui <cuitao@kylinos.cn>, Vadim Fedorenko
	<vadim.fedorenko@linux.dev>, "Mike Marciniszyn (Meta)"
	<mike.marciniszyn@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>, "Jiayuan
 Chen" <jiayuan.chen@linux.dev>, Martin Karsten <mkarsten@uwaterloo.ca>,
	Nikolay Aleksandrov <razor@blackwall.org>, David Wei <dw@davidwei.uk>, "Pavel
 Begunkov" <asml.silence@gmail.com>, <linux-rdma@vger.kernel.org>,
	<linux-kselftest@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH net-next 08/15] xsk: Receive in the device's buffer layout
Message-ID: <aw2Mct5zt+68akXR@boxer>
References: <20261124112707.118678-1-bjorn@kernel.org>
 <20261124125654.183091-8-bjorn@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261124125654.183091-8-bjorn@kernel.org>
X-ClientProxiedBy: DUZP191CA0058.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4fa::18) To LV2PR11MB868673.namprd11.prod.outlook.com
 (2603:10b6:408:422::13)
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
X-MS-TrafficTypeDiagnostic: LV2PR11MB868673:EE_|PH7PR11MB6548:EE_
X-MS-Office365-Filtering-Correlation-Id: 818be9fc-b00b-420c-2d0a-08df4ef0df35
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|5023799004|4143699003|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102130727099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: 46uv0aSKvVpZSxD8EI6981JDXbP4HdUE5x7Qq8Chy79Z2DpyFuONgSDdrCIQT2V1ZvMcm+OwDu9f8YZSjLhJ3eDofZc66tKTNaRpUhEH/3NErB8DnH+AFbTMJ0jmVOHJGQFTcF/55IoMr+vmya1L5jdVQQtk1te+NDukz//9+NVmLO0KB7Jq9wXtm/p/gjij10k3csN1sL8H5AizTuue1islRH9YlD8eDG/fuukVf4qjehkNFvYQR+IpjY+ANnkAt+nYUNHYbdkRf98u+WfeENXGqaynUgRQtMteKfvmBK+cZj0FH/BIc2Ax2aghSOstiOGm97PeOJn2VD/KtXS5Vp6XJRpyGPLc+RchbVruI+amzKqUh2d3crVtCw2uwei+3wxNyY/rM7hWFWX36HO2PMY9XbN3AzwFbXyG+dntRlbdPa7keg1TvYThgVgVc4OF1Cs94bYQiyhC3PSlM3uZeZzsvfb+CdElio0/xW2Is3e63Se7aHEBH6xPzL79/7VCYZJDhaaPNBaxmtCe0zdN0vQ5gYFrNXsmvU/YDPJKnfI/UUnSrJIUiYpPVle4FRswYuGutzj23RHJ7qJOORb94vbe1WDf86QIHu2yTGecOgZ1BpKgFx18V2NlnRPqN8XR9wCvd0egQzwHe+mwRepN1rVvHjYKX9XmJb6e4js+kVo=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV2PR11MB868673.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(5023799004)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?6AImqVMihgc9+zTEB9hNiPvxyoQXorwAeN0xKyq+64GnL7zUZVpKyzrDVd?=
 =?iso-8859-1?Q?oCu64XR99u2JDXZGAmPxSoRCoCjx20jyW1b4744AqXAk4QwmVA8q3kfziJ?=
 =?iso-8859-1?Q?7Qbjm9W/PmW47cPP8nIIZ/UIE3NQWvOg+n5jZlE+8DVEkbyfgRQVpFckvV?=
 =?iso-8859-1?Q?Y3UZYG6MlFBM185UymEZtG4tHEcD7rS9RoKdFQ1hfBdBnpgxcDAAZEmRl9?=
 =?iso-8859-1?Q?08PPoNVIgcd34TW9VlRZZHW4SbniOOE1bn58y2SCQIBHoerrGfNqqBo6Ij?=
 =?iso-8859-1?Q?tLAURC7v2AntY2mlpdwpFakKTWpN/2H7fC7nRqmbnmV51AbMSlIXJT4uOl?=
 =?iso-8859-1?Q?ayVHusnQti+vZFh4K0eH9c59jru6hoJHQ+EqSBOUNu2Ofy7dRDkWebnWIh?=
 =?iso-8859-1?Q?QpSyhLqQdpsZ4VgPsWzqTdLdgTa0wBQlBPIVzFnOOvwdydc8C8PCdcs/17?=
 =?iso-8859-1?Q?Lb0H2URywfmbaLx1c5GUKuQcign6thCaVMOg6hajQhoHEisoBekhKcHUTg?=
 =?iso-8859-1?Q?xNHqny3dBvRfwIGWOGDyeuJcLNqoQ3NnTEwSegTYmIjzSIL8tJRCtZHCzF?=
 =?iso-8859-1?Q?Ua1MMVWeshubmKDXXfbkCKm1McN1SxuhOTV3VDhn1CP25RtQCkNCsUdlx/?=
 =?iso-8859-1?Q?QZBXQFVp+1Hwx8sQ6HWxlLb72K2smWwiUKQwQHxnOPOukUF3rqtt2YTD2K?=
 =?iso-8859-1?Q?fIeNVBdvOwpyVRXnME4NfkYoMbutkVYXgW5bXv0LMkXDIYetcDWdVyurmD?=
 =?iso-8859-1?Q?3zWFpR5ALYUUvsxozucU0vOByVGZNmpjUAdwD1wcSTcqxU3yQAjoFvV7BG?=
 =?iso-8859-1?Q?5SZcQEeawAH8r1WVDITqW8Da97wemE/SAWDyXk0Mmw+8pykg6CSmQCp8xy?=
 =?iso-8859-1?Q?2YmFUIWWj0r1TMKXwytj4mrlDQMhrZ2/MI5xlBNB/n13mucMKKs8sj2oBa?=
 =?iso-8859-1?Q?CKe1Fa3i0s0LN9QskPL23zAFUfmJXWcqTz3gL7w3RbQRLaGKUAisEz0mCZ?=
 =?iso-8859-1?Q?MFAk+QDMj4HZZg9z6+W5dlmzSsDfadjFRFcu11DKToYEoEkSIuULE+1e2K?=
 =?iso-8859-1?Q?UzPwrCuJ0/5knptRbvkdxhOgUal+tY7sXV9T3T/5dAfwlUc2O7GziWFSCa?=
 =?iso-8859-1?Q?nd6LZn3w0TAOmBgs4dQBU5BJaVRIF6S7TFTn+pKIwdEMgZkhlnXi572Xxv?=
 =?iso-8859-1?Q?WvIx8I8R1GusyuCSfDmn5kjBpMOlQWaKrnjiO47lGIus88M/t5rImge+Oy?=
 =?iso-8859-1?Q?Ssqc0EdtMnLxHvX/tG4imsoalQTHF/GHsjiWn/M0+vw4WJMkWuX7CyFl9f?=
 =?iso-8859-1?Q?K7/GmiQB3K9VDRDRzWkZz5kWjCOEHh2P3r6DszAH4Kxq0uyzTwHsiN4QAg?=
 =?iso-8859-1?Q?1BwZNMYSKw5irbXRHVmUNk7BOTd/MJfCFq5U2tfP0ADgI2YUQ9qK6Skvdk?=
 =?iso-8859-1?Q?0xP84sLp+0Sc1T0S2eeJX1toowE3bItJCYKpQMi19u1AlqIxifJqk5a5lL?=
 =?iso-8859-1?Q?HwTqBzPBrfdo5U1ofvr1Vab0pZU9r+ZdSPKy+OfS68ctzNsO38PDu3VivY?=
 =?iso-8859-1?Q?yUQA2DnZuL/UAmRC289VLa9xuJS5m0bD41eqPl1aRnMCFn5lq7V8kpZGi4?=
 =?iso-8859-1?Q?jAbe5JLhWrXUwzTCHVpaRcTmEEYVRJ8m2k8Rj29QXCC+Q5qWWsukFaILxD?=
 =?iso-8859-1?Q?nnNllLXvpjEWAkZsQXpuC6lWXlPTg7mSLJyAZOldNkZiDWLqGxC9mpnDds?=
 =?iso-8859-1?Q?Adfonv9lO24X5CbLX3+y0O/SnlXdrTahM4kT91lz/s88pOzFasqKczwTW7?=
 =?iso-8859-1?Q?WIRMi84RotguYuyVvGsI3Wlu1Vf2wNk=3D?=
X-Exchange-RoutingPolicyChecked: L2oTok1KWOrBLeDT96SgU79uXr755PNVytXvvMGhlZFMHeqeimuOEVUh6eqDRyvsGOvlCdzNdaZnE88vmqMQyIwRU5+rLmuC0YFrUW1hGgbduQEQmVlgQM/sBnMoZoyszKrMzRuZpVYNWXrpdauZw/LYQ1GebjyvdFe/MrW0KPaVjQrGavqfxm8gvnaN37Yqb+2dMsUginwqc59lQu0KQPXSusviyoz0sFKcLNJRGrEnMErIgHHiLcTzOiv0ovIdHRbIOr7E9rzrxmTtvOdqOhgYBD61975GtvEa3RfP198M9m/eLYLMMubGuZyix3Ff0+QXPTUWnLuN+gFWEuFUgg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 818be9fc-b00b-420c-2d0a-08df4ef0df35
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB868673.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:47:35.5406
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WzX+J6+9XXRLEcaygmQIFxZF2v+Iohz6sv/TddEAeYkK7i2Dz29JRyhfCrAiWa1kOr7l+uJM2et+tjQeAA20BtjEexHlYXBxbdyY0d9qtds=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6548
X-OriginatorOrg: intel.com

On Tue, Nov 24, 2026 at 01:56:43PM +0100, Björn Töpel wrote:
> Currently, userspace cannot use the device's buffer layout of the
> previous two patches.
> 
> Accept XDP_UMEM_DRV_LAYOUT at UMEM registration, with aligned
> page-sized chunks and no headroom, and install the provider when a
> socket with such a UMEM binds to a queue.
> 
> A queue in the device's buffer layout has one receiving socket, the
> first that binds with an RX ring. Another socket with an RX ring gets
> -EBUSY, also after the receiving socket went, as nothing would fill
> its RX ring. Sockets that share the UMEM may transmit in copy mode.
> The provider goes when the receiving socket closes, not with the last
> socket of the pool, so that the program can be detached right after.
> The UMEM has no copy mode, so a bind with XDP_COPY fails, and a bind
> that cannot install the provider fails instead of falling back.
> 
> recvmsg() and poll() wake the queue NAPI when the RX need_wakeup flag
> asks for it, as they wake the driver for zero copy. A wakeup that
> races with unbind finds no queue, and recvmsg() returns -ENETDOWN. The
> queue NAPI changes the need_wakeup flags while sendmsg(), recvmsg()
> and poll() read them without a lock, so mark those accesses, and let
> poll() read the flags once.
> 
> Signed-off-by: Björn Töpel <bjorn@kernel.org>

minor comments

> ---
>  net/xdp/xdp_umem.c |  5 +++
>  net/xdp/xsk.c      | 82 +++++++++++++++++++++++++++++++++++++++-------
>  net/xdp/xsk_sink.c | 25 ++++++++++++--
>  net/xdp/xsk_sink.h |  1 +
>  4 files changed, 98 insertions(+), 15 deletions(-)
> 
> diff --git a/net/xdp/xdp_umem.c b/net/xdp/xdp_umem.c
> index cd8643360eb3..5989e5e0e17e 100644
> --- a/net/xdp/xdp_umem.c
> +++ b/net/xdp/xdp_umem.c
> @@ -153,6 +153,7 @@ static int xdp_umem_account_pages(struct xdp_umem *umem)
>  		XDP_UMEM_UNALIGNED_CHUNK_FLAG | \
>  		XDP_UMEM_TX_SW_CSUM | \
>  		XDP_UMEM_TX_METADATA_LEN | \
> +		XDP_UMEM_DRV_LAYOUT | \
>  	0)
>  
>  static int xdp_umem_reg(struct xdp_umem *umem, struct xdp_umem_reg *mr)
> @@ -207,6 +208,10 @@ static int xdp_umem_reg(struct xdp_umem *umem, struct xdp_umem_reg *mr)
>  		       SKB_DATA_ALIGN(sizeof(struct skb_shared_info)) - 128)
>  		return -EINVAL;
>  
> +	if (mr->flags & XDP_UMEM_DRV_LAYOUT &&
> +	    (unaligned_chunks || chunk_size != PAGE_SIZE || headroom))
> +		return -EINVAL;
> +
>  	if (mr->flags & XDP_UMEM_TX_METADATA_LEN) {
>  		if (mr->tx_metadata_len >= 256 || mr->tx_metadata_len % 8)
>  			return -EINVAL;
> diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
> index 0753fac8d4a8..c015894a6ccb 100644
> --- a/net/xdp/xsk.c
> +++ b/net/xdp/xsk.c
> @@ -55,7 +55,8 @@ void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
>  		return;
>  
>  	pool->fq->ring->flags |= XDP_RING_NEED_WAKEUP;
> -	pool->cached_need_wakeup |= XDP_WAKEUP_RX;
> +	WRITE_ONCE(pool->cached_need_wakeup,
> +		   pool->cached_need_wakeup | XDP_WAKEUP_RX);

could the ONCE'ing around need_wakeup be sent separately out of the set maybe?

>  }
>  EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
>  
> @@ -72,7 +73,8 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
>  	}
>  	rcu_read_unlock();
>  
> -	pool->cached_need_wakeup |= XDP_WAKEUP_TX;
> +	WRITE_ONCE(pool->cached_need_wakeup,
> +		   pool->cached_need_wakeup | XDP_WAKEUP_TX);
>  }
>  EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
>  
> @@ -82,7 +84,8 @@ void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *pool)
>  		return;
>  
>  	pool->fq->ring->flags &= ~XDP_RING_NEED_WAKEUP;
> -	pool->cached_need_wakeup &= ~XDP_WAKEUP_RX;
> +	WRITE_ONCE(pool->cached_need_wakeup,
> +		   pool->cached_need_wakeup & ~XDP_WAKEUP_RX);
>  }
>  EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
>  
> @@ -99,7 +102,8 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
>  	}
>  	rcu_read_unlock();
>  
> -	pool->cached_need_wakeup &= ~XDP_WAKEUP_TX;
> +	WRITE_ONCE(pool->cached_need_wakeup,
> +		   pool->cached_need_wakeup & ~XDP_WAKEUP_TX);
>  }
>  EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
>  
> @@ -817,9 +821,16 @@ u32 xsk_tx_peek_release_desc_batch(struct xsk_buff_pool *pool, u32 nb_pkts)
>  }
>  EXPORT_SYMBOL(xsk_tx_peek_release_desc_batch);
>  
> +/* Context: RCU read side, see xsk_sink_unbind() for a sink */
>  static int xsk_wakeup(struct xdp_sock *xs, u8 flags)
>  {
>  	struct net_device *dev = xs->dev;
> +	struct xsk_sink *sink;
> +
> +	if (xsk_drv_layout(xs)) {
> +		sink = READ_ONCE(xs->pool->sink);
> +		return sink ? xsk_sink_wakeup(sink) : -ENETDOWN;

nahh. return xsk_sink_wakeup() is enough.

> +	}
>  
>  	return dev->netdev_ops->ndo_xsk_wakeup(dev, xs->queue_id, flags);
>  }
> @@ -1418,7 +1429,7 @@ static int __xsk_sendmsg(struct socket *sock, struct msghdr *m, size_t total_len
>  		return 0;
>  
>  	pool = xs->pool;
> -	if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
> +	if (READ_ONCE(pool->cached_need_wakeup) & XDP_WAKEUP_TX) {
>  		if (xs->zc)
>  			return xsk_wakeup(xs, XDP_WAKEUP_TX);
>  		return xsk_generic_xmit(sk);
> @@ -1458,7 +1469,9 @@ static int __xsk_recvmsg(struct socket *sock, struct msghdr *m, size_t len, int
>  	if (xsk_no_wakeup(sk))
>  		return 0;
>  
> -	if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
> +	/* A sink socket receives without driver zero copy */
> +	if (READ_ONCE(xs->pool->cached_need_wakeup) & XDP_WAKEUP_RX &&
> +	    (xs->zc || xsk_drv_layout(xs)))
>  		return xsk_wakeup(xs, XDP_WAKEUP_RX);
>  	return 0;
>  }
> @@ -1481,6 +1494,7 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
>  	struct sock *sk = sock->sk;
>  	struct xdp_sock *xs = xdp_sk(sk);
>  	struct xsk_buff_pool *pool;
> +	u8 need_wakeup;
>  
>  	sock_poll_wait(file, sock, wait);
>  
> @@ -1489,13 +1503,19 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
>  		goto out;
>  
>  	pool = xs->pool;
> +	/* Drivers change it from their NAPI */
> +	need_wakeup = READ_ONCE(pool->cached_need_wakeup);
>  
> -	if (pool->cached_need_wakeup) {
> -		if (xs->zc)
> -			xsk_wakeup(xs, pool->cached_need_wakeup);
> -		else if (xs->tx)
> -			/* Poll needs to drive Tx also in copy mode */
> -			xsk_generic_xmit(sk);
> +	if (need_wakeup) {

code flattening maybe?

	if (!need_wakeup)
		goto or_masks;
	
	if (xs->zc) {
		...
	else {
		...
	}

or_masks:
	if (xs->rx && !xskq_prod_is_empty(xs->rx))

> +		if (xs->zc) {
> +			xsk_wakeup(xs, need_wakeup);
> +		} else {
> +			if (xsk_drv_layout(xs) && need_wakeup & XDP_WAKEUP_RX)
> +				xsk_wakeup(xs, XDP_WAKEUP_RX);
> +			if (xs->tx)
> +				/* Poll needs to drive Tx also in copy mode */
> +				xsk_generic_xmit(sk);
> +		}
>  	}
>  
>  	if (xs->rx && !xskq_prod_is_empty(xs->rx))
> @@ -1585,6 +1605,29 @@ static void xsk_delete_from_maps(struct xdp_sock *xs)
>  	}
