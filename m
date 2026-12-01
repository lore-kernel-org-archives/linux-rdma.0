Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132227;
	b=jXfI+ltYyQeDVnGwXIfmxywK6Pm8Iqkb+gK2VgFB3UOQ/cq7IUrRMFCY2giGoAnZ4Eej
	 xJkXUWInUsZFPWoqcTve4OYktJy/yDG1M6Zz3Edr54Cy+Ax4QmpIX5kXLoCP7Xa7QcWyX
	 ynHtw0YKd2OEa6bvzVzi5XrMfb6AW8esPKSSJAlu2SfYSt37NMX4vr7nq+MhjOJh4m+Lj
	 AEwBsg+QgWhjjWlzjHvgwoJfrXhgzW3BQASEmrHLLAIyicAWE44pZhk2kQRaX1ayU7THI
	 y059T2p9Wb65ngk5gaG7uLV6XVsOg+Zzl5AegZM7vioiqLvt1aiXpIZREms0ySyGHoA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132227;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:CC:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=tk7u4XEYXPQGGArWweNCRVVfUtkPzRhyLvr0pS8LglA=;
	b=Wx76jCuBfss0Ckgl7ck59xzsykEK4vxu5dsVjG4ZTPlKvYzQgPsQgJnlLXGOT/VG04wx
	 0QZiG7h7S8qCf6liBT/8s7zl1lz24KBPK4AReo4re72BpUxESPrxD14K5nrCQY+9+xTZ7
	 K1KOdVYZiw52aupajj3beoyFGL9iivVEjrJi3qPs7yZGbjmwIe1dNYeCytvaaNC4fkyUL
	 LAoz3gGaI8C8P1bBHk1LaXpH9V2JZLoAUSBeaposrO1rTx+bZ4b/grqCxV1xxfc0/BKIT
	 DEO0CTBMT593Nu8HTnq6zC0uyuVe2lxSpekMK2VbicFMrwioqxA3JBqbNdNhVcXk2vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="nzEka/Z+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE11606A32D;
	Tue,  1 Dec 2026 13:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BE11606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nzEka/Z+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796132227; x=1827668227;
  h=message-id:date:subject:to:cc:references:from:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=tk7u4XEYXPQGGArWweNCRVVfUtkPzRhyLvr0pS8LglA=;
  b=nzEka/Z+D5w80ULxsQCDB3XQmX99YkUvcVYMfInIuqc3WI4wjHn3PKqJ
   tYCxnsAWkrOgS9osmYem0t/qQe8S9u04dHpxlGO5WLlKrQRKXUKygm+A3
   /jlN8WDq2XibWaE8UA1ILBOYDvFQv0VfYT1PkN7vhPoZLHlJWbghwdLnA
   /OP8F202kUNTaOs6snNCg/caihdZQMmuLkSGAFjSlnfcLGHXbu+1Dggus
   wCXqMgoLr50RB2MQy95UVc+MYVjf/TsSo5kLJ8vWzT5uI+6BiA/9yJvB8
   aqs52sQetsPfIKQ2jFwVHfg/0jTdbUlkkim5tveVoA0+3U2U40s6MhWIx
   Q==;
X-CSE-ConnectionGUID: fjQhrF/ZRs+93RfT/NLoVA==
X-CSE-MsgGUID: wzOMYwA5SRy45DCGWJQ0Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4901778"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4901778"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:37:07 -0800
X-CSE-ConnectionGUID: wwZ5VRVxSxKySI+YKiEcIw==
X-CSE-MsgGUID: YHKFkIzCT26cK8k2LeGbzw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13057103"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 05:37:06 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:37:06 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 05:37:06 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.39) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:37:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TxSlg3lTrazHG5fX7shbNqS3UBO/eidtrsRsWj2j/NUM+Q30MeNzbwG0Q2PmKMSYQ6jVjb6mkELfuNz8SgZzccCa+pQfpNuUHrU95dnaUcN8I6yCdiUrKdBDvjm/kU24gKSE7e7qoPHDgwT3g3Ph6q2bio4QFSDUkjlmkuAFoyscNbqjU5ppa6Zym4g/CfWcnMIyy+oK0TfepUvaqTttL4zdfXFgo0O5VWJobEatMD2haLGmRXiuO+yzLWC2+oKJN4Wmq/eLDstdfhdnz44Wr/jERKP4YLgFl8qf5Kcq2AJne+Ieb4TIomPAyJRuMq7t23lTioZLTIt4VzrErckaKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tk7u4XEYXPQGGArWweNCRVVfUtkPzRhyLvr0pS8LglA=;
 b=DkcL2V905/gePZu+v8Ee5ldOnwsFDTMMskrzL8SGh/bVofFtiwMN6WODaKXcMEOkOJCyUlTT6WBJNGjNQEcfYOxqfMIoUW8pwWGz9kzdY91Q4+cR7Zh8RYLDCYI/GMioFy/1Hwv/chjsqRzTbKF31bx3Vwr5G4eZceJHF3BjQnFNjoheNz4JkBL4sOcVoHoKEb5GAVIcoI2Xt64SvuVLd6r1uZTMR4+/LuwhCWs8VIxI3M3DFRnGj52DGp8+TJssNgJxgryUoqsbAVcCBbh1xinwqOr/I0hfx7mJQ+N4k+ysFZOJSJhcXcM88nfeL4z1r5QyYw5Zo/meEhC8BEBucQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV3PR11MB8508.namprd11.prod.outlook.com (2603:10b6:408:1b4::8)
 by PH3PPF1618AF7BB.namprd11.prod.outlook.com (2603:10b6:518:1::d0a) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 13:37:02 +0000
Received: from LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51]) by LV3PR11MB8508.namprd11.prod.outlook.com
 ([fe80::a1e8:1786:e5d1:8e51%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 13:37:01 +0000
Message-ID: <4b670823-da37-4114-bbfe-9c4a7b4827b0@intel.com>
Date: Tue, 1 Dec 2026 14:36:55 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next 3/3] ice: support the enable_rdma devlink param
 in runtime cmode
To: Stefan Metzmacher <metze@samba.org>, <netdev@vger.kernel.org>
CC: Tony Nguyen <anthony.l.nguyen@intel.com>, Tatyana Nikolova
	<tatyana.e.nikolova@intel.com>, Jacob Moroni <jmoroni@google.com>, Jiri Pirko
	<jiri@resnulli.us>, Leon Romanovsky <leon@kernel.org>,
	<intel-wired-lan@lists.osuosl.org>, <linux-rdma@vger.kernel.org>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, "Jakub
 Kicinski" <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman
	<horms@kernel.org>, Willem de Bruijn <willemb@google.com>, Jonathan Corbet
	<corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
	<rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	<linux-doc@vger.kernel.org>
References: <cover.1796076486.git.metze@samba.org>
 <04b80a45d0b1544b0b32e9ee72223f09005fa51c.1796076486.git.metze@samba.org>
From: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Content-Language: en-US
In-Reply-To: <04b80a45d0b1544b0b32e9ee72223f09005fa51c.1796076486.git.metze@samba.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DU2PR04CA0257.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::22) To LV3PR11MB8508.namprd11.prod.outlook.com
 (2603:10b6:408:1b4::8)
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
X-MS-TrafficTypeDiagnostic: LV3PR11MB8508:EE_|PH3PPF1618AF7BB:EE_
X-MS-Office365-Filtering-Correlation-Id: ddeb5d23-7491-4de3-fa84-08df4fb02e11
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|4143699003|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|5023799004|11063799006|261102123227099003|261021135927099003|261022075727099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: EyHMchSQLKyS4lcj7ZbG1UrTMGqnd6e8jZrvIgxzgh88ErTYdHjQaJySKWfrSBgOS6lutdue0mxBJKZLwTGh0FGNYwYVrKtlnnPwrwUYTm13PxRTshuivhEgDkYkRHoRMkHK+NP7LNE42vJu59UF7GCkkJ+Gsb2cWrmnbSOYqPSNqMz9j/9vfUG/td0I6/UfZOECFVzJwIpBjsAaIWlQwM64k1+zjCWdDpnYdahXSZ/l/Z6NV/iusSHaVXNeXLSdjoyGDS0/GzdoLgpiBdpVpwRvJwEOUS1dUpXSPnSJjHB9zY7WlETMOeVgNJRqCbkJSx8MZD+yEKftSvEZS6+Ip4CpNRTNgaW3Jcj7YULLxW1g6M3IP4NzLQ2wGLgzOGwqKmR4c8D3E+OCO0MMRFWBDPRyWzMcRz4BcRBKCkXmXlBID73jRFHuHSpKKBM7g4mF7di5vult5j1ftZNyKG1VpoAprtMDKGAU/CENXvpoFSE0Cn7NwEdhAiofkrDq5sriOhLrWVrYsVlyZjYfnsQUO9xMB6Rt9F6Lry+E0OrFwgUcoJ5/SM94lYSxPzDJ2KD6PYfPjdRhbO1w9A9pCmo2xlMMr37tkZINvL5R366OyZ5KkrkE/f+5gojpDdnGn7cjw4ovpjTg3vQF9aFzSTyZ5C4ywh2wGB1ul/oWb2JCCKg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LV3PR11MB8508.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(5023799004)(11063799006)(261102123227099003)(261021135927099003)(261022075727099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VjF2blBuL1pSZGhuUHVDYjVKTGNmMWEzVitzcThwRjdGTWJCK29JY1lDd1ZG?=
 =?utf-8?B?UXYwUVNZL1p1MnVhcEd0UEI2dFRDVWVKNUFKTnJzZjFvQ0Z1NGxnUCtrWkhi?=
 =?utf-8?B?YnhjWFdiOHBSMS9sblFNdnllUWIxTDZzQngyK0V2Nm83UWZvYnYvTGJwc2xF?=
 =?utf-8?B?aWxQakxpdEhiNXZ3ZTBpUFU3RmQ3b3NVN045N3Y2YmE4cVFFNzI0cXJmL2h0?=
 =?utf-8?B?SCtPRE1UbldaWnNqTG9ndWdQNG5qSVFqYzlubXV6anNreGhmcWI2aWtvdjNC?=
 =?utf-8?B?cHlhN1U5T29yVE8vcktCNjlEL2VFNUhPK2ZJbWZWNlZEVlkxa2RoNHdESXRC?=
 =?utf-8?B?WHlra0JLNzhVWjN1QzVQQWhpYjFRais4MytVUkMzb2VHUkQ4S2pra2Ixd1Jl?=
 =?utf-8?B?OTJrMWNqSFFqM0xSYmMwZSswaXlhVkZDYkRxRG4xQ3pIOGFJa3UrYTNIcWdI?=
 =?utf-8?B?VCthUzVPU0tydHE3Z3BPUU5zS05rRDNWampMc0tZL3VTdytsVWcxTkQwUzR4?=
 =?utf-8?B?ZW1ERWhsQVdzYlpvSVFKQXVxM1lxa2Q3VkU1TDZabmdBYi9OaEdDangzYkNR?=
 =?utf-8?B?L2ZDZTRTd0VDSTF0Wmx2dTRkQnpwRFNyTUdGenlubFpHbjJmZmVyWlhzNlAz?=
 =?utf-8?B?TXdNY0pRL1gvQk1vMnlOOUN2aGJ4bXRxMi9BU2hiTTZ1bzdrekhzV2Z2R3Yr?=
 =?utf-8?B?N0RqWnFvVUtuMzVGMEVsVWltTkdsNFRPbEdIZ2RvSzZCUUtEVnEzQjROMktN?=
 =?utf-8?B?NzZYMk1aakk0NlNjRUxiejNkc1dPbkhBYnljeStjVmUxN3FWWm5WZEhralc2?=
 =?utf-8?B?RVFjN3hqZ2xGYXZmZDVYMG0zd2ZRVlN0R3NaaUhNR0dQaVAybFovR0NuelBD?=
 =?utf-8?B?dWRFTE5iRDFCa1Q0YXkzTEg0UDNIVHBvUVdUVHBKN1NDT2JGbzdPNkdRU0xa?=
 =?utf-8?B?dm5QV0IyOFF6RnpFZGg1U3NMeVZ0NE5SbnpOQ2dLY3h3TzF3MDZDSnMyNUk1?=
 =?utf-8?B?ZnY2WWdGVjR3bWZwMHpBOHA3S2N1Q3JPL3FyME93U0NQbVhWVStPYmIzUXYx?=
 =?utf-8?B?M09tN2lZOVdKWktJdFgvL05zbmt1UU41K2JBOW5OdVRobjZ4OHY4RGhHdlJo?=
 =?utf-8?B?bkhwRjd6MzBHSnRGUjh3cGhaZ3RSSmF5dHFoUjQzc2Z2dndtL01iN1NkbE1s?=
 =?utf-8?B?QVhyNTNlY3h4V2phVS9JTGdTOTBCcXJxd3dQR1p5NjhRaEFuQ2NoMmtXN05h?=
 =?utf-8?B?ZTROZWNJUFl3a1hQQkw0YTlralZNSkczbXNjSlFBeklqbzlhaXZ1bFV1QzZz?=
 =?utf-8?B?Mkl4Ry9lSGRMNjMrVHdoMXFNR2ROV3A0M3p5NG14ellqSW9jVHpFc2NTVUlk?=
 =?utf-8?B?VWJjRWxEV1I5TTlLaHhLMTQvM2gzTGN0WHlRUDdJay84akxlek4vaTRCbW80?=
 =?utf-8?B?Q1ZDcnJBYlZMMGlPWlU5dlJpQWx6TlNUcXh0MWlJODEvZFYxQUZkR1NHQnBS?=
 =?utf-8?B?Nm1MbHV6QnlMYnBiOXJJbnBjL1p6RmhIbTJaRmpUK3ozZjNOTUZQVGdyRHBa?=
 =?utf-8?B?aWk0ZlRBeVBHNmwySTlWQzRpUzF5WkhKUTV4MjlCRHFKbE1DV254Y1MyZ2Zh?=
 =?utf-8?B?MTI3emMwUjMvaDN4dFNhdFhaVk95SUc3LzVOUmM1OWxENzJsb1hJdk9CUnBp?=
 =?utf-8?B?QlhFNmxvcEZabXhXbVhQT2VUSVN1SjFmMjlqSk1mZGJUN3QxMGhxT1pEVUxq?=
 =?utf-8?B?bXlZNGZnb1FySVFwbThkM2J0UWRvSG5LdEprVndzNml5UVV5NEhPdHAxZVBX?=
 =?utf-8?B?b3RVbk9TTFp4QVplOEhBM2l5eGlZZUZZUDBCREhuNHgzV0hTUFFDUzlZbGtW?=
 =?utf-8?B?blRDOHBXT3M3OGkxenltRW9zd1JlZEVJSEY0cU9yS0UrTm8yTTJ3T2w1Nklq?=
 =?utf-8?B?cjFUN2RDMnFMT0ZGcS96Rk53UnNOaVZETkFkYU9XaldOTDdFZkVxMDVQdFFW?=
 =?utf-8?B?eEFXWmo5Um5aVDMwbnRkU0VhRFp1c0JkV1JtOUxLRlJkQXZZODJqTE03Lytu?=
 =?utf-8?B?WGVOZTFhNnh5SmxTSDBwd3lLZGhNNjdCQmowanFMTFBXR2VtVHc2MnlFajBS?=
 =?utf-8?B?UEhya0pXT1k4Z2ZiT2d1RGl0cFlNOXpFb3E1R3ZFUFJsYktJM0tCTzhZK25h?=
 =?utf-8?B?cTArelQyNW56Qjl0QUo2RWN5TGtPTEpIMVNuZWJ3YS9oYkd4Sk9jTkF0Y3hr?=
 =?utf-8?B?eXpJYzIzaU90eWF4eXgzYlZPQWQ3L1hpRmR4Q2RMV0FSTzl0VDJuZG1XbVFi?=
 =?utf-8?B?TkNxQkxxeks0UTBkV2huMllFbm9naWtMazg2UlpHbmFNMnVBK2tKN05XYVlX?=
 =?utf-8?Q?Zp4S6ditVzF7bOYk=3D?=
X-Exchange-RoutingPolicyChecked: PXOHXxauGJfkTxhXU7I9hWVuv7BpkVEh/KehywBj8naeG8AKJfpBmEvjsFGXwQymjj0+rxR72jFrACD6dkEGTmrrvOf7fYnRxDBsPz0wknwEdgMVBMc4y2ffHsAisCAiUwUL7SP3Z1RJraQHex70dxBKIm9xBviV9qWTQbqULmzkhr5A0n0QgMIxegDo6JrwW702s79xhS+sJlf33UwxDZ4CdrNrdQHq/eUe/q+bC1Zx+elqxocxamucLqpB613B18k2nDmAlQ4I63pZdnCBZsEzjzcoZqNWabRnG4R1COkVm58cBLrmDKNXUXBxfMDqjPqfYA0wtnHFvHLN/7/WRQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ddeb5d23-7491-4de3-fa84-08df4fb02e11
X-MS-Exchange-CrossTenant-AuthSource: LV3PR11MB8508.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:37:01.8175
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QLSiCEasKOgdZQIz2Yj+9K9hMH03KpDC35Ufw9FhoMMt8Yin4SgkiL7A2KDfzeAQlukVPLq9wFprzDZnEkwpCFZNjcbS90r9vj3KV1lNdAs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF1618AF7BB
X-OriginatorOrg: intel.com

On 11/30/26 11:10 PM, Stefan Metzmacher wrote:
> The enable_rdma devlink param controls whether the RDMA auxiliary
> device (irdma) is instantiated, but only in driverinit cmode. Changing
> it requires a devlink reload, which also unregisters the netdev, so
> its addresses, routes and other configuration are lost.
> 
> Add the runtime cmode, which only unplugs or plugs the RDMA auxiliary
> device and leaves the netdev alone:
> 
>    devlink dev param set pci/0000:03:00.0 name enable_rdma \
>            value false cmode runtime
> 
> Unlike setting both enable_roce and enable_iwarp to false, the
> selected RDMA protocol is kept, and the auxiliary device stays
> unplugged after a reset or when switching between RoCEv2 and iWARP,
> as ice_plug_aux_dev() checks the new ICE_FLAG_RDMA_RUNTIME_DIS.
> 
> Enabling it at runtime requires it to be enabled in driverinit cmode
> and enable_roce or enable_iwarp to be set, and a reload resets it to
> the driverinit value, like for mlx5.

Looks nice, thank you. Given your test scenario from cover letter,
I think it "works enough" for ice to consider a pure improvement :)

Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>

(please carry the tag if you happen to change things slightly due
to other feedback, like flag rename, additional locking dance, etc)

sidenote: you could keep CC list from the commit msg under "---"
section to achieve the same w/o inflating the (merged) commit msg
