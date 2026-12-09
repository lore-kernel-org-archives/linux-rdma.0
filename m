Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796842252;
	b=PdYxOnliPsdgEWG+fVBZePi7BG79vfcZZbGw7qXfExX6qZaSPXgtJRRmfwj+nSZ8Shpa
	 EiXbEbvKNNDdgsSz5BSWB4eb8mjO1cvIRjUnu0JBlYPsVDEUmrU0u4E3D6/AT7cPcDzxu
	 vKu60dOiq1ufDEOTw9pW7xBvseiGmOJDab0Y85UX9p8fRptyhlqCdodql+FCRm4uP6kF9
	 mTKHfBQ98SwdeuHK07/PdWAnLB8wZ3oejp4SBKWM+7rgkLKfYA59iYtyYC6DeDoUjKSjV
	 nmL7JX7SfVqmS4BE1luT/8VzWspS8rEHARcMPcgPTXrjHSGV+cgiZdCxmpLzrvkfAkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842252;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=XrOzZNUq+lwrCHe/18dfa6oOHc+SgSBQhSR+JODY+9g=;
	b=Q9ecGJT9DJMBSt+rkF033kdyzBDiff2iVWgKb6Bpb2Tp2d7lzOthMIcqXrb7LZKiSmjM
	 PWXOAJ6N1+qS0I9Yjx3uFiagwTb7z83G26DLtYl210/1A2ZSwlET5UZEuv6C3qIofmiJM
	 menZBMaEUDl4SSP5FmjtJwabyJAkLX065uRUtgeuqMkJUG5fPhGIrcH+Pt0LgThFDWdzp
	 WzF+lKIpQFP0JKrFosYSJvP0ycLjL3g28qI8+8UVqwaLMxyQJaNXRdojLMYrhf2tCG65r
	 MR03BfHZs/hSQeywM8dSHuNlMNEHN1Ok/bky+yuIBpRTA9TmaLSVxDISoyUW9emrVZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N5bQj7tv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.45
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010045.outbound.protection.outlook.com [52.101.85.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0384A606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 18:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0384A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=N5bQj7tv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=C4rknk1zl9iyjHjBn2NTQzHN/9A+gTSjRHLCTBpqBFy6y8C07u/qECweqB5cuMZbcpcD0vgu2A5ciiKcsFtg4T7Oyh5tPgzaeELSbmbTC/LxTBU5jvpduzBgpawNGx8MLrsh00C8tcM78SPE7rudM8wNxwxycPxX6E5tU3Mi3rMyBmHEKVN6knu7KMAn0dWjN3DYypI6CGrsyDXYdkhg4TkpcDbgmzKZ5KxyyGaHGpEKWYmRFtrI2dGmg7Q2SDYQiaa+NxYLRPoOG0/4fTeh1+nZ7IZXBGRmWrK8C5XBLlKZcjJfrj0VN+5F0futOMMjA/QrRd/uh4FNoTZy0K06bA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XrOzZNUq+lwrCHe/18dfa6oOHc+SgSBQhSR+JODY+9g=;
 b=QXeGKTU+H//vxmC0xddTTyP7jHPPgAxPNIqnk9BbGRuT0wH5lcw8Lc3HjhxL4QZGa7NVH/45xbkzTFEYpr1x0CPENZsemI5oSwJ75URURf1tVDZ+Q4EfQ0qzrxAj6kf8FY4BYACgWRi9S83xaK9YHKst0n6MnagjpdYfyNB4FDLEOBFZTMH7XBc7E4DuCKYR0ApeQyNeQooJCBIcjtTISnb5jMLukUoUBsFSXhGbgDJ4btMCPkEYfK2TxoUCE4jwvG34Uz+EWemjq/rsKLfQpHeWOzIWMxsPHUfbPVSHyevq6SrG0hw+90vF3PA1MrIyqP7618+rQervIL2YdZR2pA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XrOzZNUq+lwrCHe/18dfa6oOHc+SgSBQhSR+JODY+9g=;
 b=N5bQj7tvu9sJnqm+6hFoy7LzVdeMhHqg6Bzicl+UJ7/qvSjSYsxmjhNhHj9vaRlkaYBVGTRu16UKX9Nta0SF5teZU7mMTLLCFuWiIeaAppQvnMeyH7B/EZLY+fg4jieguNZk7a9LmhgmKQVW3ML8qbxPdgKkjr7hlEmm+5LDwATwvPyDHx9e9cqHwWvLxfBJAIG2ufOuZw5+dNrm8F/JGrjjiJuNjhTxo1xdJBkaZeTtHA1CSwA89uJyuzYY2XiWWhjySfrQuH29Sn9MXnNUYNCSj4Cnqerl7NPLJqdlKsuCwUYEeDKVP3hsDy+avibBoT/XIhkFIwgbxCeGtt/3yw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV2PR12MB5917.namprd12.prod.outlook.com
 (2603:10b6:408:175::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Wed, 9 Dec
 2026 18:50:39 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 18:50:39 +0000
Date: Wed, 9 Dec 2026 14:50:38 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jacob Moroni <jmoroni@google.com>
Cc: tatyana.e.nikolova@intel.com, leon@kernel.org,
	linux-rdma@vger.kernel.org, jdz@google.com
Subject: Re: [PATCH rdma-next] RDMA/irdma: Fix PBLE size overflow
Message-ID: <20261209185038.GA1860667@nvidia.com>
References: <20261207193113.3151137-1-jmoroni@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207193113.3151137-1-jmoroni@google.com>
X-ClientProxiedBy: YT4PR01CA0472.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:d6::15) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV2PR12MB5917:EE_
X-MS-Office365-Filtering-Correlation-Id: 7419adce-d766-49c1-8c7e-08df562551a7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|56012099006|10067099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	5nRI5XagDeIYjjlfo4yhKGsmn229HHfe9NdV95i/ZCFnYmG+Yq3X25YUlZZ1U3CX3fsE9kL/UgIlY/sJwIjk5q40xUmCWjEJK2WEveAwYOBO09HHBFHclPfRDJ9NXzu6M7gP8Q0LmD3BrBD+9fq98XYv+Q4yoCZi0cENIP5hGq1ClNG+GlAFgNGdTV171NJEfRojvmJBFZbxCHkzKHyjvdgtnf3vJEep5OTD/PkmLnN3PQ7kK+b7t8Cd30LrKou+d1LfG78k55SGmxOGksdzFIm8bXKRfcB9nx7QuH6HSbxxjOplKH5JoLXmsg/aTgDrwVTI1kLXIc6u67s8tpSI9oI2SboQCo2XQR2Gnk2guNgpCglqwkxYlpKPYtaOVHJg2GLXZIKxR2TEnU0NaP0YE7apzOcf7HCoGXxEFFLX9pxAgrbYsFTN+MtD8KkE1a61shQODogvQ2RI1bKcUuKo2neYiDvTdsd+vnHDuyO4p0otmGdoaObfnImpnNaSsiE7oQfzjJlk/fKVY2k/iPiKpuIJg7bI17git224gQZkVAE3S/3DgvyjFyPK/aBV3SF1vxDB97gVpG/aiWTCSidCBIN/vNgxFh9MoX6dRpHTP0ncWkDWPr98N9MuJbZoanL0LDnCD6mx/+9ugltdZaEaosTpSWL9rWUDXmUThL+BOHQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(56012099006)(10067099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dS5XZpQnHBA7MVGwvRKeJvA8jFgHRO52uBB8lp5AdFrWm97Gpp62UCVI+R0f?=
 =?us-ascii?Q?Q/npWihlp5wlrZT0yC034r0+Rdp+ESFUdBnDJFO3vc7HLY2iBT8uLTtTMzU9?=
 =?us-ascii?Q?GzJdrI3dzXYkJb3DATEcm/z5bxP33Tc6ydld4AAB5vK7uh/wGkL0NOuEw5h8?=
 =?us-ascii?Q?ad5UGZpPAzdu2UaiOUodH553vcSba3glF/dqohmMxNvcMkJeSeL7CwMCJbHH?=
 =?us-ascii?Q?oP/8gE8jO3dldDAx1VcanmZxWTYVSS5aPueR9fq7diGOI1a40QxKpsZM93s3?=
 =?us-ascii?Q?ae9etNEcnCPdSAD0n6AHlsfk61pXx7uuzRE4hS8qF/QIjecUiwP0a4A+SOPL?=
 =?us-ascii?Q?oG+GN1E9bG761vnh6t4f9UQ3mFF0O/AoU3pWV3W9RKfP9dOcQWLyILEZk4bB?=
 =?us-ascii?Q?DMlEfpZdfusNeCYkiaHxNJXuKw358K+X6GaHd4OhK8mU3scqAGvJvRLw3bJ1?=
 =?us-ascii?Q?mTR93XMWibAGPNaT8tDBVpLK3aZuYSFjpWiLs5vbGHt79XXWGkyf45Gpe4Aj?=
 =?us-ascii?Q?sLnk0k0dop9IVSclC7rSMPZZ4b+2GDGYd7qYTiseh/AeE+hyKh49z2FwBOxC?=
 =?us-ascii?Q?FGMgRVIx4GSxVG85mhEE8V9MwkkFnRINnbUfwh6jqhyoyEACy+ScvyC0ObXK?=
 =?us-ascii?Q?WQ98FTaSeEr6LuuBcCguC/omI8PbSmIvXxzx5CzH+qZu4j+C2v5xVfr2gMsa?=
 =?us-ascii?Q?gfwR1LLsW0uhxZdWP4+otTOcWBo9J0vMO50GDIZI6Hz+RNIrgLHS2J6olIG4?=
 =?us-ascii?Q?hYninYV7IjcyT66hVSf3TeNa6efVZfshpL8AhmU3ox3jYEyeEWs2nxFbpjIJ?=
 =?us-ascii?Q?FFwmVDqhMJw7olmmyiAHmidCtvbP0joiulpSpqC1QwFybTl14iNk00Ei95UK?=
 =?us-ascii?Q?E0O11FCbdlEFOoOIDSKFIlscQKpDwLDvDU1cj5dPLCpjykCdg5e9BchGu/XQ?=
 =?us-ascii?Q?NQTI4qlb7n/ni/w0MwLS0/dr+4mcOw4rPqb+J1XtDJI1GgutQ+QXkUidmL6n?=
 =?us-ascii?Q?7MCTPk1++KoyNEwQKcUCYwjWPi/GJFaQYdfcLda3ZoDr6VVlrIQ0XCNCCY2f?=
 =?us-ascii?Q?g0lmZpCwY3vIP9WAZHtLTdPpMYKNljdwYVTMYa5/3S6raBDdQ8J73f/021oa?=
 =?us-ascii?Q?XUVZghsVVTTurffs6RHWrkXhryODoTKxwp0n0Ubd+M+BQ4GQdyEHpKfDjszv?=
 =?us-ascii?Q?5vI+mJJc0t6pmG3eHhKlBxzic89VqNAL8xQ8qaQATX4M+33FRsVNMm8Dym9+?=
 =?us-ascii?Q?BfQsA63Yv3JADaAueaMd5cL62Kx8Rwtj6X31KzfX2DJ5EvbYPFly5AKHLwCc?=
 =?us-ascii?Q?5Jt8nmhu4O8LMgCxLgPjimiesblO9K1HBP98k30/8f6k/lErHrfJNAGELhEa?=
 =?us-ascii?Q?LzanbyO0RN+S7GUPtWbB2g2njqawORkPzMF42Hy4sCUC32wcjEfX/ezgP9WH?=
 =?us-ascii?Q?bhusPYLZC6mbTki25uhtkZWMhmPdXPh6SHzaete9LKOSV83vShRFQjUza/7I?=
 =?us-ascii?Q?f2b1qesL92cjQ9pCC7NIJqluDs8siTbo6VdfzAJYhNgz4idgufQXT1amR0ij?=
 =?us-ascii?Q?v43VqU2rMLI9+b9B9kN6r6/lHMnCl3cSNsgzJIQlE7zMb4vytmNxSZEv9zCs?=
 =?us-ascii?Q?2gT/aVozWz80+3bFo0zx3Cwswd+1L3fxpDt7x+VQnLi/Rq8q1329fD+VXR5r?=
 =?us-ascii?Q?rq+FAxLXf5/HhWdQ3FCGco25OuyhcgvxVdUFCNI+vZ/FcEkS?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7419adce-d766-49c1-8c7e-08df562551a7
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 18:50:39.5328
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1/ywMm8MSXDoFoZRsqi0/iB/ZYL6uGg/sWx6V1TFhgTLQiktz2w7tx4dxhffvMI8
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR12MB5917

On Mon, Dec 07, 2026 at 07:31:13PM +0000, Jacob Moroni wrote:
> get_lvl1_pble() computes the allocation size as total_cnt << 3 in 32
> bits. Registering a non-contiguous MR of 2 TiB or more with 4K pages
> makes the shift wrap, so only a small (or empty) PBLE allocation is
> made and irdma_copy_user_pgaddrs() writes past the end of the chunk.
> 
> Fix this by doing the shift in 64 bits. Also, have irdma_get_pble()
> reject a count of 0 or a value greater than the PRM can ever provide.
> 
> Fixes: e8c4dbc2fcac ("RDMA/irdma: Add PBLE resource manager")
> Signed-off-by: Jacob Moroni <jmoroni@google.com>
> ---
>  drivers/infiniband/hw/irdma/pble.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)

Applied to for-next, thanks

Jason
