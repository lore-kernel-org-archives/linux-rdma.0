Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797895653;
	b=NRsFMJ4o8sP+fJvrmFB54qCnaj0N5objh+lLddFZa0m7HLkM8WZpgGHKH2DEE+19hhMU
	 Wokq9+CfhlLjPYeRCQGm+ZWQdFIU6oI7IBafqJLX1QmIwrmLm7SBwQSU//ucJds+MTdYo
	 NC/VhLEisha3XpM1EQeEXfyAyg9MdptcLNJr3eIC3WI+QfmNdRZTn/LpQHA3BposLE4IO
	 I/5caDMk23o0CaXiQBM2wG8I8FrXAUUpmiF2AG1UW+jvw9rZMpGkuiPrJfRoGR2UZD/7+
	 0ZaC7/AXrkYbfMeIKRYVGuh5JkJt8tzi+zruR6n/ZWmotwyFveJF4NdeXl1XcXk9crQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895653;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Content-Type:Content-Disposition:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=cEh7hNafBhUYn01b3oKj2r0EtPFTCIMM/MhOw6lgB24=;
	b=0z5YYmBEYwBCCLfPPVv1mdPCWUjj/MvQZOSJ+Nnj9ONkaYTbxPpk69XBLRIQaunu9URH
	 0uBwKqfi3wA8zm/3L4RL/IN9w+e/FXYTyi15Ls5gIMOQ1Tl0PClwdbPQxsMyt3qpuWpqR
	 whF5+FHDAnBlpatPt9pygEgvXzel1R0kuHW7SPFNGpSgmUp5QwVkmZHcCJducwLbCavsg
	 cw+yovjjnFK2cIOD/NKsw01xSn9YEOPfGCn6VztMga/9BNa5qpkWzBu9nW0Lt0reRCT1D
	 h/LD2n7h1bSfPy1NWx6/VkY2wiSm8wQkFtvLj5Wunp+rpyhcuI+CuN7z/K19Zu7Zb2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JckfDpEx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.61
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011061.outbound.protection.outlook.com [52.101.52.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193EE606A31A;
	Mon, 21 Dec 2026 23:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 193EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=JckfDpEx
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=syp+6ao4VxXpNQ5k4pr/SYrKd10YWnZjm33BU6AaojjASqjVz2p3Eihe/sI9c+PEw1+c/D6uk1F2uFrcTU/WmzopvP2jdZnZFaLFPZozJOnkOoSbB/AzHmTv3+BCB0VSn9pMMlY8Gwg6B7tjTVaETICBbdWirMOFR1+Sv/qW718g61CzQFiHvhXCRtau19KB7DPQo7QVk98DO9Z759AXLrGWGuDjcZStWjVwC7fQk4DNzzjWRM9oxyWcgfyhuMqXyJPC1ON9EJ4lgSilUkQl3QjYKcnxQcN6dcIQdsEy1Xx/exOxxik5dwvIN01wG9PM3+hIEMHRyOaumgPGn9cC9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cEh7hNafBhUYn01b3oKj2r0EtPFTCIMM/MhOw6lgB24=;
 b=FJiiXdzKwzSODisMInCvIA5LW1NcWEo/wRTCpaod3BBvepaBkG5x9NRRDTODKFESiCot0RnXq7HrWWNtWbEYLsKSs9X/Vg/vPTT4+mmqWim/XOEfPHwxLt+My4JzQATbqhweNVCZ92nTVBryJXR8wWrrCzoM6vpnu6KRClU2Vu3AcbJ9qlf5nu2PTmaCFi8Wljvfwk3k6Fv50M6H+Wisk7PSsy2xvwlVZhyXfSSZex7FZGRazkEqbLe0sYsM69rzlcn1aXmaWOhj41dQkMjkCYJ7bti6yUi3u5yDbnvbCbPe9AXlNcnPo4gWl4JGzLhv92iQmtKSF01+q0v1obNzDw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cEh7hNafBhUYn01b3oKj2r0EtPFTCIMM/MhOw6lgB24=;
 b=JckfDpEx0LuuMI1+a1krSlyTqKzYi4U1ClGxA1yV8SVxVRK+HG4WzjbWNiIw6meOPJqXgX3fB2KGIy/kBJ4f3WV+AjJQqaYrsd2ZFouQojHgQ+4WqbLkRONyq0P7PKUfikNHF1jmmhSgRkrmZRvARzje0PO02LUQ+FiVcBWuS4ADqcW6yKCm3v8Oh2afPiKOIvr9P+YeBcixIm7mKIKC5IEXeO4A9f4geSYB4ZOL7HG8bOK4cteBNTav0/LHT+5c1nmB9oGBcIfLtti4U4FF28B0mEHFEF10d8CQnSI4I3utJla7tKZ/silBFdFWzXl1Vr3oRZVofs1bfXAExPPdYw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MN0PR12MB6029.namprd12.prod.outlook.com
 (2603:10b6:208:3cf::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:27:29 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:27:29 +0000
Date: Mon, 21 Dec 2026 19:27:28 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-rdma@vger.kernel.org, linux-cxl@vger.kernel.org,
	linux-kernel@vger.kernel.org, Dave Jiang <dave.jiang@intel.com>,
	Saeed Mahameed <saeedm@nvidia.com>
Subject: [GIT PULL] Please pull FWCTL subsystem changes
Message-ID: <20261221232728.GA400981@nvidia.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="DSGcbGdPB4EXUmlv"
Content-Disposition: inline
X-ClientProxiedBy: YT1PR01CA0050.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2e::19) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MN0PR12MB6029:EE_
X-MS-Office365-Filtering-Correlation-Id: 916f28d9-ec4c-4e9b-ca4a-08df5fb9fb15
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|10067099003|261009223027099003|261021121427099003|261026140227099003|261022105027099003|261102123227099003|261028144727099003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	NX+37yUO97Y6uyb91JeB4Ml920yOvxiAOkXlL/va8QwxKfnenLrEGTxzC+y/7FzSAwn9ka8mZc2q/s44gbDBL+xT+RlgtD9wPxvorN9jHdcAupNjrkiRGLqzlRTDrB+oxx5uf9nIlxGH/ixiByVd+Hx1WMlNSEbueUeU4yHKIHMHFCxp1g95L8tlOnID4xArbQ7f4x/qC8FHsYbmMp1HAuYqO6Iu6/PSWwSzEXfFdjuarvTequQ7vSIyfX+FmjV4pdWP9wd+dM2LW5w7s/FGJ16QOtqWX01P8/+x9+5e9QLwVG7E5BXu7rAQu5zUok+XvhNLxutwdwK54yIj4Pk//qzSUaHQ3SKS4c+hwfYkXcHNqH3kL/H/DSDAr+wok0SNn3m4tFbUcViow1OBVd8aDLQ3O8yuYHdHfHtihy5tlIA57f+pGBBgCj2gIVWL+pfakW+qUqCl8W4MVAVzaqoKue2wR9u9zk5ZMg7/618VKir62spaT1jDh4U8NzW7q6FyL+Fb07R6HehPd1AX0UR6VjnTCVxpDi08rLebwlVeuQ2WDLFuaVtH7Xn8Zx3H+Dw0fqGWVc/NSMiTEjVqGU7iRzE2ODKHLyRWr3N2CJ+XX1wLuuKMZC0FooBOstDUffRYbuozz0wgZyWoOQ+L7TKm8z/i7egmvXajqtDyp5HBJWU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261102123227099003)(261028144727099003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Gr8Xfb5Qt1kFWGEQJ2fkYW9pJouBb55DpQJ8dcZIbxuchMvt/Ir5To2Zf0jZ?=
 =?us-ascii?Q?Jd+DMxJ4bV30fsdVoKSVyhL4kodz4EmVHONvpKae+qmfcLO6+CDUXXfC82s6?=
 =?us-ascii?Q?z5IPF0nMgm4h92ZW/dXJ7W93+XCWT0w10j5JGpER9XXBAW0qU9JvBjaubpHg?=
 =?us-ascii?Q?N7HYcET+QawyAV0kuIQQuCeE0tFnNbWFI0uUyXrjevU0VLYZTymkp1s6r8z1?=
 =?us-ascii?Q?P3Dpr7l+DnZMlnqAYpK3qol9LbyenUtwZNRFtzDgjFVxSVbh4Mn4m/0Xnm+2?=
 =?us-ascii?Q?I4COVNOQEns6RLTZia787vDAovXWXUbf2JJsR9MVj6Moo2cg7navVXHQ7D9s?=
 =?us-ascii?Q?nS8LGcvyCs3Tt1k3awkbmbxkD9vCKjE8dwmJouDLqC2pTLs/pbW5yXOyBA+h?=
 =?us-ascii?Q?43yQBtpifTkogkmJCuFCoNYq1zuq22u5IAhpfv9i/QlD3SR8SX+3QQB3aglJ?=
 =?us-ascii?Q?FvvnThLKANGj+MegspLQIfTlitmgNGl/9TyBhn2IrEm+K+KnOjdVcJHKBG/P?=
 =?us-ascii?Q?k1bxPNm/XQHCFIbNpXQAuIfhKC/i/AXgh0+rO/nnT4T7TCAsmyvzUJr+XpUN?=
 =?us-ascii?Q?aBuWcEw2S3lJ2KCy3NAywRxspq3ij/SB/qXnCVDpTKzOH2DELzbSeeAeaEws?=
 =?us-ascii?Q?pQgTF81p26lUO8gUkpQSpddUc6K4vU4GGOQ15DHa3VCUZehDDTqPs3bhP97x?=
 =?us-ascii?Q?lm+c3x2moQ9E/TDBbxdOWxDPyZx+cwmztqsA8pQ/A9lsm5ZC8UeBCLINWX+K?=
 =?us-ascii?Q?F7lLe8UNqqt1KYU9t/wUY2zViStVvJnUMIFSRpRiWsrWNzxJqN2xQIzm2Lfq?=
 =?us-ascii?Q?w19mBegd6M2bFV7pYrWqX3u1oTA6XKQwaHZQvajITPGSUeHqaK3gh2oEidvE?=
 =?us-ascii?Q?EN03H/6EdXIHomiteKJ7iuLpLLug1bdXfN3pgNtFs/xU6eWMdS//upSxgpkj?=
 =?us-ascii?Q?BYdg6nlThtrLpkrAsgS/eV/rw4czYxh4nwC+DLySNa/Wui91fIh1UnbGRPpg?=
 =?us-ascii?Q?lgoQBDy7G83a31pXO9B+o1KBx+GYuHDNhCSsP5gNbgDe6jbojrbdvHUZ6Yxc?=
 =?us-ascii?Q?T/IWgBkaQjWnfAu/zj55ukskXLZMkE8Lt03QU5VP6P4UXOc7uYG9HcyM+HMM?=
 =?us-ascii?Q?Sq8Yos5GQsdl3ctCiRUBk1K0LBbogKvWXc8uhQwVuoMP/4RgdoPB6QYxMa8E?=
 =?us-ascii?Q?h2h7ZUuHSQZ65SkS9JN3xRGiOYyY4zZBm5dA6Uxo64JkejprWBVnFIJLiI+d?=
 =?us-ascii?Q?t0RdsOMlFtl7IBhlDp+FfbWBFdpgs+4S6RFP5TgGFYPLvqQm9ELFU+4va1kW?=
 =?us-ascii?Q?prSqUFIoUbJuZq4dX3vDyVynU7IRGHttTGIdh57qhuWfgu8i06MuDgDqSLZL?=
 =?us-ascii?Q?Gq/b1dM1wC8SP3IZsGLQwZ6jyjlNo/ha8KjMj+8dZB5JzxmyosLXXni5MsX3?=
 =?us-ascii?Q?QHTi74LVaMq50RBOGGZOAbzujLHURWrGPlWs3pwuMGvYOSxogNfSiAi33QI0?=
 =?us-ascii?Q?ETJobIfqVQZvQbP6NJyX57N3oZReU99x9n6A0T+FkTa9tXsvpOGg0+FYbsDJ?=
 =?us-ascii?Q?M6Ly0FYW+z/yAx7oGgIPfydIA4lhvvSOwUzh+LZYq0hMwQZrd5KKu7+84JAO?=
 =?us-ascii?Q?Se99V5mtVnGoSAXiU3YMTPC7c3IMZ1lEeghPJl7eAZ0OyTn4ZZWrW38kh3g5?=
 =?us-ascii?Q?aXsuNj/fl/RUcHwLV2nG0HTu3PF4BKOATdlntXbe2NHrPBCX?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 916f28d9-ec4c-4e9b-ca4a-08df5fb9fb15
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:27:29.6929
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lpdLgR3qnI/a1GtK9XYQg73YwFWbyiQ2CXCeE6fCgMxagu8UL7YtdzN9cUaBeSTs
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6029

--DSGcbGdPB4EXUmlv
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

One small bugfix this cycle and nothing on the radar for fwctl right
now.

Ttanks,
Jason

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/fwctl/fwctl.git tags/for-linus-fwctl

for you to fetch changes up to 3ed98027846bf3fdb2053c626d70cde8e33ae9dd:

  fwctl/pds: Report device information length (2026-11-16 20:24:14 -0400)

----------------------------------------------------------------
fwctl 7.5 pull request

- One bug fix for PDS which didn't mark the structure length back to the
  uAPI, causing confusion in the userspace.

----------------------------------------------------------------
Avi Weiss (1):
      fwctl/pds: Report device information length

 drivers/fwctl/pds/main.c | 1 +
 1 file changed, 1 insertion(+)

--DSGcbGdPB4EXUmlv
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRRRCHOFoQz/8F5bUaFwuHvBreFYQUCaym13QAKCRCFwuHvBreF
YdH4AP9RgMms8Qnn6x2r5EMJg6NKsYVtFQr9bJ5CMXfaH+ASLgD/U8mvn1HTkxnU
D9XiFLYjb7qpWITDG/2YaPtAcWJmnA4=
=8mEl
-----END PGP SIGNATURE-----

--DSGcbGdPB4EXUmlv--
