Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.2
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797897441;
	b=kraF265jEB/FlXzelce17QRs1I/WT7/M5mi0RoA8mfRtm9sQyAQBVLkKbKlgUwsfFCCg
	 LPy/G/Tnqgs1ehE0qKQmjWURKjri+6x6/XGV3ZZbNbdb13/VxtCYl+Q1Sv4ToimmNFlwO
	 zCcxUTrKSG9hk8rlyjRUk+MrtmsLZvPcRvGq99wYySr2Uapky0fulsUqxeapndgeEuAmb
	 nQR8qZOv7Ww6vdC6sb4PEQkoqFMeiuwBVrMB6sctSZjZkFWEVD4UQN1GZpFFkw7LaMtSX
	 IQ9MUeKkqIPkwlL7eQ411bpbhIQDw2msXbWh2TPyuiqbFcLF1AONtpEUd/pl9wGT+HQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897441;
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
	bh=qoPBVVJMAf9bLWBWcHyxw1PPO1qyNEfTaCcBdL9RbZQ=;
	b=MOB/vw3UvVxDt4Rc/eSPMjpyuUduSVjSLJjsq9pr1ePJTqazig5FnWk3g3A5/dFrOEcO
	 sDtIlJBuvfdA2PFkUDM4cEYoWU+utWXtwrsLYWt31+J5YIohxhohctLCwiQ/Uj05LOcvH
	 BbPyxg/3OeIySZ3xdANctvDIdWyhqL+GlWiQG8MkVuFNiIJnLdNcgT08BCdyAHzU9NsUZ
	 GarpW5xfREDunmKOVBHrjItiNpTVO3tHVkqK7dHy5fr/+RgfwCRVQ4geHdiUc6mhKgk4t
	 95MOMTxKo7AqV3X05BDOLblIk8K1a9dkLh96Spk/JYinrjKbjlrILYEcMiCGT9UwiFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S140pZQo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.2
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011002.outbound.protection.outlook.com [52.101.57.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5103606A31A;
	Mon, 21 Dec 2026 23:57:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5103606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=S140pZQo
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NZcrXOjb7dfHfz06yyGU7DU097tKxZdCUhrTEisf/8Q+Htsjcu9u6a2kDxR3TyWJLae44brtFIiY0+CWevEVP6FEv0VHjcOFE77IMGI0WQvV1ejK7KeEBhoz15SbFRyZRbYGhzy8orXibWflxeaeZQJtkRhdKHzabPUpkYFLFlE0qzyfnbWu09UFlzM/aP7cg1031mrmxwY97utqsrz7aeZZvtngntWBmRcwfL1AgftsiM5vtyMrQEzFy/mfxPjc8wRiQZUrGuPKUAik6uAA2uNbboc+dJIm+KD4cUoxDfy5ZXxswzNXETZBj/4ZGWkxORpSZ1ozR5OQFudt7ZnDpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qoPBVVJMAf9bLWBWcHyxw1PPO1qyNEfTaCcBdL9RbZQ=;
 b=ZxpWYWgrM0Mjgg4VOPXl8bX9Lyu9ICIYRjXwRjWovF58j2N7FVnP6i2//nm2wHI2G0Bo7brRojFzdGvp++a+S4UaDX29sJhjaPie633dSjuUeOF8JcH/KVDdSonjc/ry1XbLJKtvgDzS6IMruSfk5EnvVDVPygqOy9bCwxn9exGWsnwNZQsBRBiuQbYkVCdkUjaH6qR6zcykxCU9UA2srhzlHzKxtjhhkMwdpHiEvWnTifnFs66JyVbw/fmyVALF/OXysKkOR5Agg+68mhyYE80T+T1lCQvmpaIvbjZfrTVGlL5RGQ6Oyz7gwG4YPEnGj0yykYYY7XT35tzl6CSUGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qoPBVVJMAf9bLWBWcHyxw1PPO1qyNEfTaCcBdL9RbZQ=;
 b=S140pZQoNKtUKxipArYKPEow5vXpqPHLW9oqK+43S+uPDZoRrgxLMYvt7uC/O+Zm8oHgIfFY0YYafT6+j1+GXbpi8yEjItvsAB0U7dyn5ntl7C8OlSxWLaTJvDgodPxryRU74C4PBYs5RDGOL2x94z2gKICyBArNzQ2emWgsxVYBp8yHzxJ6XfIlRSv6bmhGEoqhArhAwLUqC2FYjuBW+RQslZjA01G7IvCiRw8/Y239bgOdehNSyEHSCARhkixsm7CBm4r/myKE0oXD2T+PsonR/SlB7eeJnLH2At0CalP3E+8TKtyOO/797hKdfqytoxDDqFwA51C2MDg8Nzi05w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by MN2PR12MB4109.namprd12.prod.outlook.com
 (2603:10b6:208:1d9::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:57:14 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:57:14 +0000
Date: Mon, 21 Dec 2026 19:57:13 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
	Leon Romanovsky <leonro@nvidia.com>
Subject: [GIT PULL] Please pull RDMA subsystem changes
Message-ID: <20261221235713.GA404921@nvidia.com>
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="xXLf/7LKr5JgUMpO"
Content-Disposition: inline
X-ClientProxiedBy: YT4PR01CA0274.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:109::27) To CHBPR12MB731189.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|MN2PR12MB4109:EE_
X-MS-Office365-Filtering-Correlation-Id: 255ea5ed-5988-40f5-2e49-08df5fbe22b7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|18002099003|10067099003|261009221727099003|261022075727099003|261022113327099003|261022105027099003|261009223327099003|261009221227099003|261009220027099003|261009223027099003|261021123027099003|261021121427099003|261102130727099003|261102123227099003|261021135927099003|261026121527099003|261026140227099003|261028144727099003|6133799003|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	S5CJbyBEuNYCfKJE8a2MltDdOB1hrtvA1xLWTgLGFMyacs9cY2lwAWGguUu8tSEDVw/17phJc6w65Ln5FjlXN/hn3ldi9PwrHde8O/W3dDEznc8hLhVc5kFg7ZMZ3W3V4RTAAWYYbZTMfZ43ZXOpYTV9qUo8+hayS1YnXrEnhWy+thm6JXfnG5Kd6FbRbxj1lbr/BI78gZ5z/RTi/d1dZhfC8cB6jgTw1aoNEinrm4VFREFPOhTsWpN6Qixjcazo9wTqZISst+/Pv/vz8Vtrw1MU2yvcFS9Z6WTiNkx7u8jxTxxLTZCg22Wv6/j0q73ckas5pCl/mYHx1dYyG1ZAqXNp7d6jS2FiePYcXdaenY6bBWG6tfqGr8fAWbBxz2O19lsrg6cYX4iPgMZq8VNPXM+m8fb/HaGS3NYkbx2SK4SWp9IAlxDgOt0SdXRB/z/AIuzTXWty1TX4TRWdgZjy0fxnKSOrf3Rak6vbFaTN4vbA5GRRUIq8+CErV/JYlaAKlRsATrf4/50/Lt4ECV+5ixIbToO8SIHkjs/TlWiRigCln8102aFSoQt4jO5p10uyr5fBW/w1vps61L8EPUYFPanTiZ0fYoNs9TeP60jQnq37E5NDbF2jRYJeNWp/Mn6jFoSnowwTP2D7Lls7+gsV7zY/bU5UD3Fx0XqsTeSA12Q=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(10067099003)(261009221727099003)(261022075727099003)(261022113327099003)(261022105027099003)(261009223327099003)(261009221227099003)(261009220027099003)(261009223027099003)(261021123027099003)(261021121427099003)(261102130727099003)(261102123227099003)(261021135927099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?RDVXeWVOU0R0ckFrVEhnTzJLSDFGOTd4NU5JQkJoYXdnWFI2Zml3YU9nL1Fq?=
 =?utf-8?B?K2JLdEpYaWp5VEYyYXZSaWJ4UDJZVDZNYSt2L3IxS3NLMGxJUk4rcVlRS0gr?=
 =?utf-8?B?VzRib3lWZyttNUEwYmlnWHhkWUFydjNlMWhmcmZCQ3YzMHpOZ1phd1NKcjhr?=
 =?utf-8?B?VTdwa2Z4KzdGSHdRUVpsbWxpZEhMWnEvTnRsQ2w5THZuUmU3a3c0MFlqMXJX?=
 =?utf-8?B?ZWNhdUlmMitTdWtLVmJIS2s4TUhDc2Z2U0Fya0pJVDhJU0hKU0F2WnlrOTFL?=
 =?utf-8?B?ck50MG5ocUI2blhMODN3ZDBFdU9BYXpOSzR5MjJXdHI4SU8yNUlvMzE2Wllx?=
 =?utf-8?B?NFB3RERZZGNZcmE0Zk1PS3A5amZSTXdsWVdRRzFJaGx0bDR1TTRVVTR4NmxF?=
 =?utf-8?B?OWR1OXpzcE1ESTdFa2hsVEZRY05SQUkzdDE3ZU5lNkdZM3NMS09DbXhSb1VC?=
 =?utf-8?B?ZHpOMlVuR3VWSWdVNlNQMUliVVBZMXhSaUNyeWJHanFGbGloa1NVR0sxRHJu?=
 =?utf-8?B?aGZ4Y2VJdFBPOHJiQklUTUdlQ1dFOFNRS09KQjdTL3A5YVJjV25WVDJ0a3I4?=
 =?utf-8?B?Y0RZUmt1QzJ6eFlFaFQzMkh6TDNtM0tTdmEyOG10c20xYnFzazNYTXRBalky?=
 =?utf-8?B?MVhTRnl1eFJDZFppZy8wUVVRZ2kzR04xOG5ZNm9hSWczMjVvenZoQzFvVGo5?=
 =?utf-8?B?dVBZcGZra3BZcXVuTGwvZjdkSS8zdTlheCs3cHBhUytDT1dFZFdzZlR1bnZI?=
 =?utf-8?B?bHNWTmowSVdITGk1QlVBNDdCeng1YWl1Nisraktxcm9ZUnpaTlE4a0tNWmpP?=
 =?utf-8?B?SThsNEZnTzF0MjZBVkdzN1dKTFVRWFQvejVsSHVvZkVRUlphSHZvc21PRnha?=
 =?utf-8?B?SDNCYW1RN3NFbXQzb2xCc3V3eHh4dklWSWJzd09BM3owa1M1OFA0QUx0T242?=
 =?utf-8?B?SWRXZzdGREJOd2toRUo0aWcxTktVSDBXeWtxTmJUbUVnTWRMU2Y2eWFwaGlr?=
 =?utf-8?B?cjI1c0hZeW02blJ6OCtVaGxFc1ZxMk9kUFZjRW1sK1Y1TW0vK0MrWG9hQTNj?=
 =?utf-8?B?OGVaRU1mK25ia0R6dS82WGcxVE1QRXFoZFphN2tnODg1d3VrYkxuN0VzbW9z?=
 =?utf-8?B?bmZrdjBjUzZhRDdqSFV5ZzQzWlFDN0dGdytvTFh0ZGtXdk00by9EYi9PMFRH?=
 =?utf-8?B?ZGxSNGhhaVJqME1aeU9ibUVsL1lwVmNMckJvL211dEFsZk1QbkNUelJPTVpQ?=
 =?utf-8?B?TUpURkJQZzZBSmxVQUZ2emJvVTBEblJxVUFWeFlBOWZFQUxWVFdSUURjSUhF?=
 =?utf-8?B?K1lBVmhPR1hVS0tkNC9xNVBlL1hKM2JVcHF6OTlmQ0hnSHgva2NSYmlLckoy?=
 =?utf-8?B?UHlEQTlyRTVGUlkwU1JXZENVb2tZNjE0L2RiTjV4YU9LNkRLUHdmczZUWURP?=
 =?utf-8?B?UmRjZHdjVzZwRzVkeHFtZ0tBaG10Vm1jK3pJWEtFbFJmd2R3dTNMNkZnZDlK?=
 =?utf-8?B?Mi9uZWQ5b3hkQldlQ1VUcHpDVEt0SWVCeWVmbFVyWExjeU13TmRBZW94SWxr?=
 =?utf-8?B?V3UvMFMyeE1malVqMGdveThCZ2NiNnBCWmk5VXRtSmRUbXF6RzQvSWlaNG1M?=
 =?utf-8?B?ZlphZTliU0JQa2lGcFQyeXZuWUExNHVqREhRdVVqUEptU3RxSit6NmpFN0M3?=
 =?utf-8?B?dFk2NkFPbi9ZUDE4UVVtRUVFQkFsdVFxcGdxYnNOcHJydU5MT0lFN1ZoZWhI?=
 =?utf-8?B?QlhiaHRuNHQwMDhmRkdiN3ZFeCtvWjlEQndSdnN2N1d1NkcwcTFDelhBN25S?=
 =?utf-8?B?UGZoY2UwQ0h1MUJWc2wvaDZHOXBYOWRhVU4yM3NmVmpuNk14Wngzd3NYL3VF?=
 =?utf-8?B?Y2hFZW5OV2E3ekRsM3VaVXZoMXVSTTQvaDVBSnZzNEtGN3g2TFNhcGhRWWRq?=
 =?utf-8?B?TWdyUHp4UTJYWkxIK0E1Q3ZCblZmN0VpTWV5RElLL1VYZ0VkaUFRYjBFOXp2?=
 =?utf-8?B?VkE1SE0wdTdtR3ZzU2p0YU5KNkpPaTRHeEd1aWpzdlI4aWZuQmZzQkRSdkZP?=
 =?utf-8?B?WHA2eXh3U28wTEtpdFk1ZWRRQ3BSMnE5dGFqdlIxcDFxWFJFL092Y2dZaTZw?=
 =?utf-8?B?NGZnb01QUDhlY1ZZc3NISy80VWVkd1VhSVI2QTVHT3pZOG84emJ3amxJaHVh?=
 =?utf-8?B?VTlqZS9HR0c5U2pTYkZjWEZhaXFRZ3ZLY09Mek5vTkNBQ3JyazZYZUNMRlVh?=
 =?utf-8?B?bTk5ZGR1Ym1MVnpTeVBwT1dseEp4eS9ybDlpUHRBZTQ0ZHNkTHhDejdKTUdk?=
 =?utf-8?Q?8PIj1p/oJXfEDUl9h0?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 255ea5ed-5988-40f5-2e49-08df5fbe22b7
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:57:14.2465
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n/SF7eFP4t6nc7rNVQI98fAgUtudRJgzc3ZfDWKadxIPCppoJXVtqY+CN5i+4mly
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4109

--xXLf/7LKr5JgUMpO
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Another bumper cycle, and there is still stuff on the patchworks that
will have to wait till January.

There are several merge conflicts with rc, they are not too difficult,
and Mark has them all in linux-next. The tag for-linus-merged with my
merge resolution to v7.4 is also available to pull, I've attached
that diff below.

Usually I wait till the end of the week to send this so the shared
branches are already merged and I can scoop up any net related
conflicts. Mark didn't flag any net issues so I am sending it early to
make the holidays easier for everyone. I'll keep an eye out if
anything comes up.

diff --cc MAINTAINERS
index b0793bdcfbc1cc,108f16c465a425..dfec8d8b89e014
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@@ -13123,8 -13110,7 +13110,8 @@@ L:	linux-rdma@vger.kernel.or
  S:	Supported
  W:	https://github.com/linux-rdma/rdma-core
  Q:	http://patchwork.kernel.org/project/linux-rdma/list/
 +P:	Documentation/infiniband/maintainer-profile.rst
- T:	git git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git
+ T:	git git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git for-ne=
xt
  F:	Documentation/devicetree/bindings/infiniband/
  F:	Documentation/infiniband/
  F:	drivers/infiniband/
diff --cc drivers/infiniband/hw/irdma/verbs.c
index a306d178866ca0,9cc1b65eea2672..8e19f4fffc59d4
--- a/drivers/infiniband/hw/irdma/verbs.c
+++ b/drivers/infiniband/hw/irdma/verbs.c
@@@ -1,29 -1,22 +1,44 @@@
  // SPDX-License-Identifier: GPL-2.0 OR Linux-OpenIB
  /* Copyright (c) 2015 - 2021 Intel Corporation */
  #include "main.h"
 +#include <rdma/uverbs_ioctl.h>
 +#define UVERBS_MODULE_NAME irdma
 +#include <rdma/uverbs_named_ioctl.h>
 +#include <rdma/ib_user_ioctl_cmds.h>
 +
 +ADD_UVERBS_ATTRIBUTES_SIMPLE(
 +	irdma_cq_attrs,
 +	UVERBS_OBJECT_CQ,
 +	UVERBS_METHOD_CQ_CREATE,
 +	UVERBS_ATTR_UMEM(IRDMA_IB_ATTR_CREATE_CQ_SHADOW_BUF_UMEM, UA_OPTIONAL)
 +);
 +
 +static const struct uapi_definition irdma_uapi_defs[] =3D {
 +	UAPI_DEF_CHAIN_OBJ_TREE(UVERBS_OBJECT_CQ, &irdma_cq_attrs),
 +	{}
 +};
 +
 +static struct irdma_pbl *irdma_setup_q_pbl_from_umem(struct irdma_device =
*iwdev,
 +						     struct ib_umem *region,
 +						     struct ib_pd *pd,
 +						     enum irdma_memreg_type reg_type,
 +						     struct irdma_mem_reg_req *req);
 =20
+ /**
+  * irdma_fmr_pages_per_page() - HW pages needed per PAGE_SIZE page in an =
FRWR.
+  * @dev: sc device
+  *
+  * If PAGE_SIZE is one of the HW supported page sizes, then it can be dir=
ectly
+  * used. Otherwise, we need to break PAGE_SIZE into multiple HW (4K) page=
s.
+  */
+ static u32 irdma_fmr_pages_per_page(struct irdma_sc_dev *dev)
+ {
+ 	if (PAGE_SIZE & dev->hw_attrs.page_size_cap)
+ 		return 1;
+=20
+ 	return IRDMA_HW_PAGES_PER_PAGE;
+ }
+=20
  /**
   * irdma_query_device - get device attributes
   * @ibdev: device pointer from stack
diff --cc drivers/infiniband/hw/mlx5/devx.c
index b8161abbe68426,2277160d9a33be..968867593fe28a
--- a/drivers/infiniband/hw/mlx5/devx.c
+++ b/drivers/infiniband/hw/mlx5/devx.c
@@@ -2340,9 -2333,7 +2340,9 @@@ static int devx_umem_reg_cmd_alloc(stru
  				   int access)
  {
  	unsigned long pgsz_bitmap;
- 	unsigned int page_size;
+ 	unsigned long page_size;
 +	size_t num_mtt;
 +	size_t inlen;
  	__be64 *mtt;
  	void *umem;
  	int ret;
diff --cc drivers/infiniband/hw/mlx5/ib_rep.c
index 4796eb51bf5407,c460018d04754c..ca90ff89ce2f50
--- a/drivers/infiniband/hw/mlx5/ib_rep.c
+++ b/drivers/infiniband/hw/mlx5/ib_rep.c
@@@ -22,6 -22,15 +22,15 @@@ mlx5_ib_set_vport_rep(struct mlx5_core_
  	if (!ibdev)
  		return -EINVAL;
 =20
+ 	/* Only Vports that are not native to the LAG master eswitch need to add
+ 	 * demux rule.
+ 	 */
 -	if (mlx5_eswitch_get_total_vports(dev) <=3D vport_index) {
++	if (mlx5_eswitch_get_total_vports(mdev) <=3D vport_index) {
+ 		ret =3D mlx5_lag_demux_rule_add(rep_dev, rep->vport, vport_index);
+ 		if (ret)
+ 			return ret;
+ 	}
+=20
  	ibdev->port[vport_index].rep =3D rep;
  	rep->rep_data[REP_IB].priv =3D ibdev;
  	ndev =3D mlx5_ib_get_rep_netdev(rep->esw, rep->vport);
diff --cc drivers/infiniband/ulp/srpt/ib_srpt.c
index fc530ddf489ce4,a2af0882eff5ad..dba38ca09b10ab
--- a/drivers/infiniband/ulp/srpt/ib_srpt.c
+++ b/drivers/infiniband/ulp/srpt/ib_srpt.c
@@@ -1115,10 -1121,9 +1121,11 @@@ static int srpt_get_desc_tbl(struct srp
  	} else if (((srp_cmd->buf_fmt & 0xf) =3D=3D SRP_DATA_DESC_INDIRECT) ||
  		   ((srp_cmd->buf_fmt >> 4) =3D=3D SRP_DATA_DESC_INDIRECT)) {
  		struct srp_indirect_buf *idb =3D srpt_get_desc_buf(srp_cmd);
 +		u64 total_len =3D 0;
  		int nbufs =3D be32_to_cpu(idb->table_desc.len) /
  				sizeof(struct srp_direct_buf);
+ 		size_t desc_off =3D (uintptr_t)idb - (uintptr_t)srp_cmd;
 +		int i;
 =20
  		if (nbufs >
  		    (srp_cmd->data_out_desc_cnt + srp_cmd->data_in_desc_cnt)) {
@@@ -1130,14 -1135,18 +1137,26 @@@
  			return -EINVAL;
  		}
 =20
+ 		if (nbufs =3D=3D 0) {
+ 			pr_err("received SRP_CMD with an empty indirect descriptor table\n");
+ 			return -EINVAL;
+ 		}
+=20
+ 		if (desc_off + struct_size(idb, desc_list, nbufs) >
+ 		    recv_ioctx->byte_len) {
+ 			pr_err("received SRP_CMD indirect table (%d descriptors) that does not=
 fit the %d-byte IU\n",
+ 			       nbufs, recv_ioctx->byte_len);
+ 			return -EINVAL;
+ 		}
+=20
 +		for (i =3D 0; i < nbufs; i++)
 +			total_len +=3D be32_to_cpu(idb->desc_list[i].len);
 +		if (total_len !=3D be32_to_cpu(idb->len)) {
 +			pr_err("SRP descriptor lengths total %llu does not match advertised le=
ngth %u\n",
 +			       total_len, be32_to_cpu(idb->len));
 +			return -EINVAL;
 +		}
 +
  		*data_len =3D be32_to_cpu(idb->len);
  		return srpt_alloc_rw_ctxs(ioctx, idb->desc_list, nbufs,
  				sg, sg_cnt);
diff --cc drivers/infiniband/ulp/srpt/ib_srpt.h
index 78bba741489ec8,d9061aa65c1a89..595958b196d4ff
--- a/drivers/infiniband/ulp/srpt/ib_srpt.h
+++ b/drivers/infiniband/ulp/srpt/ib_srpt.h
@@@ -224,9 -223,8 +224,9 @@@ struct srpt_send_ioctx=20
  	struct ib_cqe		rdma_cqe;
  	enum srpt_command_state	state;
  	struct se_cmd		cmd;
 +	u32			buf_len;
- 	u8			n_rdma;
- 	u8			n_rw_ctx;
+ 	int			n_rdma;
+ 	int			n_rw_ctx;
  	bool			queue_status_only;
  	u8			sense_data[TRANSPORT_SENSE_BUFFER];
  };
diff --cc drivers/net/ethernet/mellanox/mlx5/core/en/params.c
index b0fc1fdd1339d9,159f79302a0801..60c349f746f9ad
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
@@@ -911,10 -911,11 +911,11 @@@ static void mlx5e_build_rx_cq_param(str
 =20
  static u8 rq_end_pad_mode(struct mlx5_core_dev *mdev, struct mlx5e_params=
 *params)
  {
- 	bool lro_en =3D params->packet_merge.type =3D=3D MLX5E_PACKET_MERGE_LRO;
+ 	bool no_pad =3D params->packet_merge.type =3D=3D MLX5E_PACKET_MERGE_LRO =
||
+ 		      params->packet_merge.type =3D=3D MLX5E_PACKET_MERGE_SHAMPO;
 -	bool ro =3D MLX5_CAP_GEN(mdev, relaxed_ordering_write);
 +	bool ro =3D MLX5_CAP_GEN(mdev, mkc_order_write_after_write_ro);
 =20
- 	return ro && lro_en ?
+ 	return ro && no_pad ?
  		MLX5_WQ_END_PAD_MODE_NONE : MLX5_WQ_END_PAD_MODE_ALIGN;
  }
 =20

Thanks,
Jason

The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63fb:

  Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git tags/for-linus

for you to fetch changes up to 3e89eb91d933d52e6d160df46d26516103537b7d:

  RDMA/iwcm: Prevent re-entry in iw_cm_accept and iw_cm_reject (2026-12-20 =
21:50:51 +0200)

----------------------------------------------------------------
RDMA v7.5 merge window pull request

A big cycle. There are a few significant new features, and the stream of
AI and tool found bug fixes for long standing issues continues:

- Adversarial mode for mlx5 in confidential computing guests. This is
  probably the first of several "driver hardening" efforts we will see in
  the kernel for confidential computing. The goal is to prevent a rouge
  device from compromising the kernel when a strict iommu is in
  effect. NVIDIA thinks this is comprehensive for RDMA, backed by their
  internal fuzzing and tooling.

- Completion Counters are generalized into Completion Actions (uAPI
  compatible). Work requests can now name an action to trigger, and a
  new memory action writes to user memory on completion. This is for
  transports that complete out of order. EFA implements it

- New IB_ACCESS_UNORDERED optional MR access flag, and optional access
  flags are now accepted by all the reg_mr paths. This is to support
  efficient use of new PCIe UIO ordering semantics by reducing the number
  of ordering waits required.

- mlx5 tries a pinned revocable dma-buf import first, so the mkey can
  be sized exactly for P2P memory and doesn't need ODP.

- RoCE bond GIDs are kept across an active-backup failover when the MAC
  doesn't change, so live QPs keep working on mlx5 LAG

- Kernel RC QPs for mana_ib, which allows kernel ULPs to use it. Also
  ECE support

- 1-step UMEM based QP/CQ/SRQ creation for irdma

- NIC_RX_CLASS steering domain in mlx5, letting a privileged RDMA
  transport manager classify non-RoCEv2 packets as RDMA

- Smaller driver features: mlx5 exposes the default Q counter set ID to
  DEVX, EFA has 300Gbps speed and node description, ionic has the v2
  atomic WQE layout and PD-scoped DMA MRs. bnge has its netdev
  preparation for the coming RoCE MPC support

- mlx5 now finds the core device through the PD or ucontext of each
  object instead of assuming a single mdev. This is groundwork for
  improving PCI multipath "socket direct" support. It comes with a large
  dev/mdev naming cleanup

- ib_dispatch_event_sync(), used by mlx5 to replay P_Key/LID changes
  lost during probe. On SR-IOV this left IPoIB without carrier

- The DREQ/DREP forced disconnect from v7.4-rc is reverted because it
  regressed NFS/RDMA. It is replaced by an ib_cm fix that reports an
  unsendable DREQ as IB_CM_DREQ_ERROR, so rdma_disconnect() no longer
  waits forever

- Security relevant fixes: iWARP port mapper netlink now requires
  CAP_NET_ADMIN, srpt no longer leaks stale kernel memory to a remote
  initiator, hfi1 no longer allows mprotect() to upgrade the read-only
  status mmap, mlx5 DC QP types are capability checked, and rxe copies
  the send WQE out of shared memory before using it

- Many hardening fixes for bad network and user input in rxe and siw,
  and for the iWARP TCP/MPA parsing in irdma

- Bug fixes and minor cleanups across bnxt_re, cxgb4, EFA, ERDMA, HFI1,
  HNS, ionic, iRDMA, iser, iwpm, mlx4/mlx5, mthca, ocrdma, qedr, rtrs,
  SRP/srpt, usnic and IPoIB. Common themes are error unwind leaks,
  integer overflows, use after free under races (ucma multicast, compat
  devs, iwpm) and teardown ordering

- A maintainer profile for RDMA, which documents the branch workflow,
  stable rules and the bug report requirements for rxe/siw

----------------------------------------------------------------
Abdifatah Suruur (1):
      IB/hfi1: clear VM_MAYWRITE on read-only STATUS mmap

Abhijit Gangurde (5):
      RDMA/ionic: key recv completions by producer index
      net: ionic: add an RDMA capability word to the LIF identity
      RDMA/ionic: preserve atomic operands in the send WQE
      RDMA/ionic: Destroy admin CQ before freeing its adminq
      RDMA/ionic: Wait for in-progress reset when killing admin

Abhishek Mohapatra (3):
      RDMA/bnxt_re: Disable CQ overflow detection on P7 adapters based on F=
W support
      RDMA/bnxt_re: Set CQ coalescing max buffers to 1 for CQs with depth 1
      RDMA/bnxt_re: Simplify PSN size and QP HWQ setup paths

Akiva Goldberger (11):
      RDMA/mlx5: Enforce dev/mdev naming for device pointers
      RDMA/mlx5: Rename to_mdev() helpers that return an IB device
      RDMA/mlx5: Select the PD and SRQ core device through the PD
      RDMA/mlx5: Select the core device through PD for QP commands
      RDMA/mlx5: Cache the MR core device and resolve the MW's via its PD
      RDMA/mlx5: Select the AH core device through their PD
      RDMA/mlx5: Select the QP core device through its PD
      RDMA/mlx5: Resolve core device from ucontext for DEVX resources
      RDMA/mlx5: Cache the CQ core device and resolve it via cq_to_mdev()
      RDMA/mlx5: Resolve the bfreg UAR-index core device from the ucontext
      RDMA/mlx5: Resolve UAR and mmap core devices via the ucontext

Amit Kumar (2):
      RDMA/ionic: size the MR PTE reservation to max_sg
      RDMA/ionic: set the SQ WQE color bit

Andrew Stellman (16):
      RDMA/rxe: Fix NULL dereference when invalidating an unbound MW
      RDMA/rxe: Fix the copy offsets in __rxe_odp_mr_copy()
      RDMA/siw: Reject opcodes a user send queue may not use
      RDMA/siw: Reject a zero length WRITE segment that announces more segm=
ents
      RDMA/siw: Don't send stale data for a queued zero length Read Request
      RDMA/siw: Honor the sg_offset in siw_map_mr_sg()
      RDMA/rxe: Require a responder resource for FLUSH
      RDMA/rxe: Zero struct rxe_mmap_info on allocation
      RDMA/rxe: Zero the AtomicETH compare field in fetch-and-add requests
      RDMA/rxe: Release responder MR on receive CQ overflow
      RDMA/siw: Reject an MPA reply too short for the IRD/ORD block
      RDMA/siw: Fix NULL dereference when disconnect races the RTR callback
      RDMA/siw: Flush the ORQ when CLOSING or TERMINATE moves to ERROR
      RDMA/rxe: Bound MR copy and flush chunks to MR pages
      RDMA/siw: Fix overflow in inline SGE length check
      RDMA/iwcm: Handle CLOSE before passive establishment

Andrey Misiurov (1):
      RDMA/ucma: reject a second join of the same multicast address

Changyul Lee (1):
      RDMA/cm: Read the remote_id_table root under cm.lock

Chengyu Liu (1):
      RDMA/ipoib: cancel the AH reaper synchronously on teardown

Chiara Meiohas (2):
      RDMA/uverbs: Permit dma-buf export to work with pinned importers
      RDMA/mlx5: Move dma-buf MR init out of ODP-only compilation

Chris Mi (1):
      net/mlx5: Add MLX5_PCI_PF_TYPE_QUERY_PF to mlx5_ifc

Cosmin Ratiu (1):
      net/mlx5: Add PSP header extension length match field

Cygnus Qiu (2):
      RDMA/rxe: reject MRs whose iova range wraps, keep ODP lengths unsigned
      RDMA/siw: don't complete a fenced READ twice on flush

Daniel Wade (3):
      RDMA/iwpm: fix use-after-free of the netlink request object
      RDMA/iwpm: reject a port-mapper reply meant for another request type
      RDMA/iwpm: keep the port-mapper request data inside the request

David Hu (7):
      RDMA/irdma: Plumb uverbs_attr_bundle for QP, SRQ
      RDMA/irdma: Register irdma UVERBS ioctl namespace
      RDMA/irdma: Support UMEM attribute for QP creation
      RDMA/irdma: Split CQ setup to umode and kmode
      RDMA/irdma: Support UMEM attribute for CQ creation
      RDMA/irdma: Support UMEM attribute for SRQ creation
      RDMA/irdma: Free cq with a safer cq num reference

Dragos Tatulea (3):
      net/mlx5: Add capability filtering in adversarial mode
      net/mlx5: Catch too low max number of EQs
      net/mlx5: Add macros for reading log-based caps

Edward Srouji (11):
      RDMA/mlx5: Warn on pending software WCs at CQ destroy
      RDMA/mlx5: Respect pgsz_bitmap when reducing the DEVX UMEM page size
      RDMA/mlx5: Validate port number in handle_port_change()
      RDMA/mlx5: Don't let a slave port mark its master active
      RDMA/mlx5: Flush system error and slave port event work
      RDMA/core: Derive enforce_security from the cache event
      RDMA/core: Add ib_dispatch_event_sync()
      RDMA/mlx5: Pass the port and subtype to handle_port_change()
      RDMA/mlx5: Activate the device in a stage of its own
      RDMA/mlx5: Replay port configuration events after probe
      RDMA/mlx5: Register event notifier before IB registration

Gregor Dick (2):
      RDMA/ionic: allocate a PD-scoped DMA MR
      RDMA/ionic: use the v2 atomic send WQE layout

Guangshuo Li (2):
      RDMA/srp: Fix potential fast registration list leak
      RDMA/ocrdma: Fix potential EQ table leak

Habil Eren T=C3=BCrker (1):
      RDMA/core: Fix slab-use-after-free in kernfs_find_ns()

Hungyu Lin (2):
      RDMA/mlx5: Fix cntrs_max_index overflow when binding flow counters
      RDMA/mlx5: Check the DM type before mapping a MEMIC operation

Ilia Kolominsky (5):
      RDMA/core: Add memory Completion Actions
      RDMA/core: Add memory Completion Actions to resource tracking
      RDMA/efa: Update device interface
      RDMA/efa: Report the admin RESOURCE_BUSY status as EBUSY
      RDMA/efa: Add memory Completion Actions support

Jacob Moroni (18):
      RDMA/irdma: Fix potential UAF during SRQ limit AE handling
      RDMA/irdma: Drop unused SRQ table from resource memory
      RDMA/irdma: Fix QP handle assignment for SRQ completions
      RDMA/irdma: Check QP handle before decoding CQE errors
      RDMA/irdma: Fix CQ scrub for SRQ associated QPs
      RDMA/irdma: Release SRQ slots during CQ scrub
      RDMA/irdma: Add budget to CEQE processing loop
      RDMA/irdma: Wait for all refs to drop when destroying RoCE QPs
      RDMA/irdma: Fix QP ID leak when QP creation fails early
      RDMA/irdma: Fix SRQ ID leak when the SRQ depth is rejected
      RDMA/irdma: Reject a PBL backed CQ shadow area
      RDMA/irdma: Validate legacy user QP sizes
      RDMA/irdma: Check user queue buffers against the queue size
      RDMA/irdma: Validate iWARP TCP header lengths
      RDMA/irdma: Validate iWARP TCP option lengths
      RDMA/irdma: Fix MPA v2 private data length handling
      RDMA/irdma: Do not flush WQEs when a RoCE QP is moved to SQD
      RDMA/irdma: Fix PBLE size overflow

Jaeyeong Lee (2):
      RDMA/irdma: publish APBVT entries after hardware setup
      RDMA/irdma: do not acquire zero-reference listeners

Jiantao Shen (2):
      RDMA/hns: Fix potential buffer overflow in tracepoints
      RDMA/hns: Fix SMMU F_PERMISSION fault on RQ inline WQE buffer

Jiayi Zhang (2):
      RDMA/rxe: Fix lost send task wakeup when throttling on in-flight skbs
      RDMA/cma: Don't touch the device when cancelling a route query

Joel Granados (1):
      RDMA/cm: Const qualify {ucma,iwcm}_ctl_table

Junxian Huang (1):
      RDMA/hns: Exit rereg_mr directly when MPT destroy fails

Junyoung Jang (1):
      RDMA/iwpm: fix memory leak in iwpm_add_remote_info()

Kang Pu (1):
      RDMA/irdma: Generate IB_EVENT_QP_LAST_WQE_REACHED on error transition

Konstantin Taranov (9):
      RDMA/mana_ib: Allocate and map fast-registration MRs
      RDMA/mana: Create and destroy kernel RC QPs
      net/mana: Extend GDMA encoding for new RDMA WQEs
      RDMA/mana_ib: Maintain kernel RC QP state
      RDMA/mana_ib: Post receive WRs on kernel RC QPs
      RDMA/mana_ib: Post send and memory-management WRs on RC QPs
      RDMA/mana_ib: Poll RC completions using PSN and FSN progress
      RDMA/mana_ib: Flush and notify CQs when kernel QPs enter ERR
      RDMA/mana_ib: Handle error CQEs for kernel QPs

Lee Jones (8):
      RDMA/bnxt_re: Allocate SRQ SWQ before creating HW SRQ
      RDMA/erdma: Check ib_umem_find_best_pgsz() return value in erdma_mem_=
init()
      RDMA/erdma: Validate user CQ buffer length in erdma_init_user_cq()
      RDMA/erdma: Reserve QP XArray slot before publishing QP
      RDMA/qedr: Fix double dma_free_coherent() in qedr_alloc_pbl_tbl()
      RDMA/qedr: Preserve error code in qedr_create_user_qp()
      RDMA/irdma: Clear pbl_allocated after freeing PBLE on registration er=
ror
      RDMA/irdma: Do not set affinity hint when request_irq() fails

Leon Romanovsky (9):
      RDMA/mlx5: Add NIC_RX_CLASS steering domain for RDMA classification
      Merge remote-tracking branch 'bnge/bnge-roce-v3' into wip/leon-for-ne=
xt
      mlx5: Adversarial mode for confidential computing guests
      RDMA: Add a maintainer profile and document branch workflow
      RDMA: Document requirements for stable fixes
      RDMA: Document SIW and RXE reporting policy
      RDMA: Document release-cycle rules for bug fixes
      RDMA: Require full panic output in bug-fix commit messages
      RDMA/ionic: Revert the admin queue timeout increase

Mahanta Jambigi (2):
      RDMA/mlx5: Read the CQ consumer index under cq->lock when arming
      RDMA/uverbs: fix WQ lookup leak in modify_wq error paths

Maher Sanalla (1):
      RDMA/mlx5: Expose the default Q counter set ID in query port

Mark Bloch (1):
      RDMA: Preserve fixed-MAC bond GIDs across failover

Michael Gur (20):
      RDMA/mlx5: Allow optional access flags in DM registration
      RDMA/mlx5: Allow optional access flags in DEVX UMEM registration
      RDMA/core: Allow optional access flags in dmabuf reg ioctl
      RDMA/core: Allow optional access flags in reg mr ioctl
      mlx5: Rename IFC bits of relaxed ordering fields
      net/mlx5: Add IFC bits for new ordering caps
      mlx5: Consolidate mkey ordering setting into a single core helper
      net/mlx5: Enable relaxed ordering on resource dump mkey
      net/mlx5: Enable relaxed ordering on FW tracer mkey
      vfio/mlx5: Enable relaxed ordering on the live migration data mkey
      RDMA/mlx5: Enable relaxed ordering on ODP null mkey
      RDMA/mlx5: Converge UMR access-flag cap checks
      RDMA/uverbs: Add new Unordered MR access flag
      RDMA/mlx5: Support new Unordered access flag
      RDMA/mlx5: Enforce relaxed ordering when HW requires it
      net/mlx5: Add NIC_RX_CLASS IFC bits
      net/mlx5: fs, treat ALLOW as a conflicting action upon merge
      net/mlx5: fs, refactor RDMA transport manager root namespace init/cle=
anup
      net/mlx5: fs, add NIC_RX_CLASS steering domain support
      RDMA/mlx5: Expose NIC_RX_CLASS flow table type to userspace

Michael Margolin (7):
      RDMA/efa: Report device node description
      RDMA/core: Rename Completion Counters object to Completion Actions
      RDMA/core: Allow work requests to trigger Completion Actions
      RDMA/core: Use a single operation type enum for Completion Actions
      RDMA/core: Don't require QP attach support for Completion Counters
      RDMA/efa: Reject unsupported Completion Action QP attach types
      RDMA/efa: Validate the memory action length on creation

Moshe Shemesh (2):
      net/mlx5: Extend nic_cap_reg layout to its full register size
      net/mlx5: Add IFC bits for SW RoCE monitor matched packets counter

Nikhil Agarwal (2):
      RDMA/ionic: Unlink flushed QPs and CQs before dropping the reference
      RDMA/ionic: Cancel the EQ work instead of flushing it

Nikhil P. Rao (1):
      RDMA/ionic: Wait the device command timeout for admin queue commands

Owen Gentry (1):
      RDMA/irdma: Scrub software flush completions on QP destroy

Peiyang He (1):
      RDMA/iwcm: Prevent re-entry in iw_cm_accept and iw_cm_reject

Potnuri Bharat Teja (1):
      RDMA/cxgb4: fix the length of large fast-reg MRs

Praneeth Balasubramanian (1):
      RDMA/srp: Reserve send queue and CQ space for ib_drain_qp()

Qiliang Yuan (1):
      RDMA/rxe: Allocate the MR page array with kvzalloc()

Sachin Holla (1):
      bnge: Reserve ring resources for upcoming RoCE MPC support

Sasha Levin (2):
      RDMA/irdma: Fix ABBA deadlock between qos_mutex and ws_mutex on TC ch=
ange
      RDMA/bnxt_re: Don't sleep in the UD QP stall workaround

Saswati Das (2):
      bnge: Pass BAR1 doorbell mapping to RoCE auxiliary device
      bnge: Update HSI

Serhat Kumral (3):
      RDMA/cxgb4: Use dealloc_driver op to fix ioremap leak on alloc failure
      RDMA/irdma: Clean up resources on cleanup_wq allocation failure
      RDMA/ocrdma: Destroy the EQ when request_irq() fails

Shuai Liu (1):
      RDMA/rxe: Mask the SQ producer index read from user space

Snehal Sanghvi (1):
      RDMA/mana_ib: support enhanced connection establishment

Stefan Metzmacher (3):
      Revert "RDMA/core: Force disconnect if DREP and DREQ fail"
      RDMA/cm: Report a DREQ that can't be sent as IB_CM_DREQ_ERROR
      RDMA/cm: Use cm_queue_delayed_work() in the remaining places

Suyuan Wang (1):
      RDMA/iwcm: Require CAP_NET_ADMIN for iWARP port mapper netlink messag=
es

Thomas Fourier (3):
      RDMA/ionic: unmap query QP buffers with their mapped size
      RDMA/ionic: sync the query QP buffers before reading them
      RDMA/ionic: sync the page table for the device after filling it

Tom Sela (1):
      RDMA/efa: Report 300Gbps link speed

Torra Sowmya (2):
      IB/hfi1: Remove unused trace events
      IB/hfi1: Guard SDMA sequence trace events

Tristan Madani (2):
      RDMA/rxe: copy send WQE to kernel buffer before processing
      RDMA/rxe: copy send WQE to kernel buffer in completer path

Uri Dar (2):
      RDMA/mlx5: Fix DEVX UMEM mailbox size truncation
      RDMA/core: Don't warn on oversized bundle allocations

Wanhui Fu (6):
      infiniband: cxgb4: Add cleanup on failure path in c4iw_init_module()
      IB/hfi1: fix error paths in hfi1_mod_init()
      IB/mlx5: Fix a potential memory leak in setup_qp()
      RDMA/mlx5: Remove redundant kernel CQ resize code
      RDMA/ocrdma: Free the local key when MR continuation fails
      RDMA/iser: Fix a resource leak in iser_send_data_out()

Weidong Wang (1):
      RDMA/core: Use the checked ndev in rdma_read_gid_l2_fields()

Yehyeong Lee (2):
      RDMA/srp: refuse a target that cannot receive an SRP_RSP
      RDMA/srp: do not DMA-sync a receive IU past its mapped length

Yi Lu (1):
      RDMA/mthca: Release AV entry when host memory allocation fails

Yiran Qiu (1):
      RDMA/rxe: match a duplicate request to a resource of its own type

Yishai Hadas (20):
      RDMA/mlx5: Try pinned revocable dmabuf import by default
      RDMA/mlx5: Don't WARN on a user iova that can't be mapped
      net/mlx5: Add mlx5_trigger_health_work_force()
      net/mlx5: Derive adversarial mode from CC guest memory encryption
      RDMA/mlx5: Reject QP transport types not enabled by FW capability
      RDMA/mlx5: Require IB_QPT_DRIVER for the DC vendor QP types
      RDMA/core: Suppress kverbs_provider for adversarial_mode devices
      RDMA/mlx5: Set ib_device::adversarial_mode from mlx5_core
      RDMA/mlx5: Remove duplicate mlx5_ib_umr_context struct
      RDMA/mlx5: Add shadow FIFO infrastructure for UMR completions
      RDMA/mlx5: Verify UMR CQ polling against a hostile NIC
      RDMA/mlx5: Keep the UMR QP failed once a forged CQE is detected
      RDMA/core: Set the CQ comp_handler after its poll context is set up
      RDMA/mlx5: Ignore completion events for a kernel CQ that is not ready
      RDMA/mlx5: Validate EQE port and GSI port before indexing devr.ports[]
      RDMA/mlx5: Validate firmware RQ/SQ state before sqrq_trans[] lookup
      RDMA/mlx5: Clamp log_max_cq_sz shift in CQ size checks
      RDMA/mlx5: Clamp log_max_* shifts in QP and WQ limit checks
      RDMA/mlx5: Clamp log_max_* shifts in query_device and ucontext paths
      RDMA/core: Report and enforce adversarial mode via GET_CONTEXT

Yong Liu (3):
      RDMA/srpt: Initialize commands before returning BUSY
      scsi: target: Clear all control read scatterlist entries
      RDMA/srpt: Prevent uninitialized read buffer disclosure

Yuansheng Yang (1):
      RDMA/bnxt_re: clear sq->swq pointer on error in bnxt_re_setup_qp_swqs=
()

Yuho Choi (1):
      RDMA/bnxt_re: Don't republish a QP whose destroy failed

Zhenwen Liang (2):
      RDMA/rtrs-clt: Fix a lost wakeup in rtrs_clt_put_permit()
      RDMA/siw: Order the RQE flags load before reading the RQE

Zhu Jun (1):
      RDMA/mlx5: Return ENOMEM when allocating a MEMIC operation fails

Ziheng Wei (3):
      RDMA/mlx4: Use the right list member in push_deleteing_req()
      RDMA/usnic: drop redundant kobject_get() in usnic_ib_sysfs_register_u=
sdev()
      RDMA/erdma: Free common IRQ before destroying CMDQ and AEQ

=C3=96mer Mete Kaya (1):
      RDMA/rxe: hold req_pkts lock in get_req() to fix data race

 Documentation/infiniband/index.rst                 |   1 +
 Documentation/infiniband/maintainer-profile.rst    |  67 ++
 MAINTAINERS                                        |   1 +
 drivers/infiniband/core/Makefile                   |   2 +-
 drivers/infiniband/core/cache.c                    |  71 +-
 drivers/infiniband/core/cm.c                       | 276 ++++++-
 drivers/infiniband/core/cma.c                      |  40 +-
 drivers/infiniband/core/cma_trace.h                |   1 -
 drivers/infiniband/core/cq.c                       |  19 +-
 drivers/infiniband/core/device.c                   |  23 +-
 drivers/infiniband/core/ib_core_uverbs.c           |   2 +-
 drivers/infiniband/core/iwcm.c                     |  78 +-
 drivers/infiniband/core/iwpm_msg.c                 |  65 +-
 drivers/infiniband/core/iwpm_util.c                |  15 +-
 drivers/infiniband/core/iwpm_util.h                |  14 +-
 drivers/infiniband/core/nldev.c                    |  12 +-
 drivers/infiniband/core/rdma_core.h                |   2 +-
 drivers/infiniband/core/restrack.c                 |   3 +-
 drivers/infiniband/core/roce_gid_mgmt.c            |  46 +-
 drivers/infiniband/core/ucma.c                     |  40 +-
 drivers/infiniband/core/umem.c                     |   2 +-
 drivers/infiniband/core/uverbs_cmd.c               |  16 +-
 .../infiniband/core/uverbs_std_types_comp_action.c | 287 +++++++
 .../infiniband/core/uverbs_std_types_comp_cntr.c   | 172 -----
 drivers/infiniband/core/uverbs_std_types_device.c  |  92 ++-
 drivers/infiniband/core/uverbs_std_types_dmabuf.c  |  14 +-
 drivers/infiniband/core/uverbs_std_types_mr.c      |   4 +-
 drivers/infiniband/core/uverbs_std_types_qp.c      |  64 +-
 drivers/infiniband/core/uverbs_uapi.c              |   2 +-
 drivers/infiniband/core/verbs.c                    |  12 +-
 drivers/infiniband/hw/bnxt_re/ib_verbs.c           | 138 ++--
 drivers/infiniband/hw/bnxt_re/ib_verbs.h           |   2 +
 drivers/infiniband/hw/bnxt_re/qplib_fp.c           |  61 +-
 drivers/infiniband/hw/bnxt_re/qplib_fp.h           |   3 +-
 drivers/infiniband/hw/bnxt_re/qplib_res.h          |   5 +
 drivers/infiniband/hw/bnxt_re/roce_hsi.h           |   1 +
 drivers/infiniband/hw/cxgb4/device.c               |  68 +-
 drivers/infiniband/hw/cxgb4/iw_cxgb4.h             |   3 +-
 drivers/infiniband/hw/cxgb4/mem.c                  |   7 +-
 drivers/infiniband/hw/cxgb4/provider.c             |   7 +-
 drivers/infiniband/hw/cxgb4/qp.c                   |   8 +-
 drivers/infiniband/hw/efa/efa.h                    |  38 +-
 drivers/infiniband/hw/efa/efa_admin_cmds_defs.h    | 118 ++-
 drivers/infiniband/hw/efa/efa_com.c                |  10 +
 drivers/infiniband/hw/efa/efa_com_cmd.c            |  93 +++
 drivers/infiniband/hw/efa/efa_com_cmd.h            |  37 +
 drivers/infiniband/hw/efa/efa_io_defs.h            |  26 +-
 drivers/infiniband/hw/efa/efa_main.c               |  27 +-
 drivers/infiniband/hw/efa/efa_verbs.c              | 290 +++++--
 drivers/infiniband/hw/erdma/erdma_main.c           |  20 +-
 drivers/infiniband/hw/erdma/erdma_verbs.c          |  19 +-
 drivers/infiniband/hw/hfi1/file_ops.c              |   1 +
 drivers/infiniband/hw/hfi1/init.c                  |  12 +-
 drivers/infiniband/hw/hfi1/trace_rx.h              |  26 -
 drivers/infiniband/hw/hfi1/trace_tx.h              |   7 +-
 drivers/infiniband/hw/hns/hns_roce_mr.c            |   6 +-
 drivers/infiniband/hw/hns/hns_roce_qp.c            |   4 +
 drivers/infiniband/hw/hns/hns_roce_trace.h         |   3 +-
 drivers/infiniband/hw/ionic/ionic_admin.c          |  20 +-
 drivers/infiniband/hw/ionic/ionic_controlpath.c    | 106 ++-
 drivers/infiniband/hw/ionic/ionic_datapath.c       |  45 +-
 drivers/infiniband/hw/ionic/ionic_fw.h             |  32 +
 drivers/infiniband/hw/ionic/ionic_ibdev.h          |   8 +-
 drivers/infiniband/hw/ionic/ionic_lif_cfg.c        |   1 +
 drivers/infiniband/hw/ionic/ionic_lif_cfg.h        |   1 +
 drivers/infiniband/hw/ionic/ionic_pgtbl.c          |  41 +-
 drivers/infiniband/hw/irdma/cm.c                   |  68 +-
 drivers/infiniband/hw/irdma/cm.h                   |   3 +-
 drivers/infiniband/hw/irdma/ctrl.c                 |  13 +-
 drivers/infiniband/hw/irdma/hw.c                   |  88 ++-
 drivers/infiniband/hw/irdma/main.h                 |   2 +
 drivers/infiniband/hw/irdma/pble.c                 |  12 +-
 drivers/infiniband/hw/irdma/puda.c                 |   4 +
 drivers/infiniband/hw/irdma/uk.c                   |  64 +-
 drivers/infiniband/hw/irdma/user.h                 |   3 +-
 drivers/infiniband/hw/irdma/utils.c                |  32 +-
 drivers/infiniband/hw/irdma/verbs.c                | 850 ++++++++++++++++-=
----
 drivers/infiniband/hw/irdma/verbs.h                |   5 +
 drivers/infiniband/hw/irdma/ws.c                   |  21 +-
 drivers/infiniband/hw/irdma/ws.h                   |   1 +
 drivers/infiniband/hw/mana/cq.c                    | 356 ++++++++-
 drivers/infiniband/hw/mana/device.c                |   2 +
 drivers/infiniband/hw/mana/main.c                  |  20 +-
 drivers/infiniband/hw/mana/mana_ib.h               | 162 +++-
 drivers/infiniband/hw/mana/mr.c                    |  84 +-
 drivers/infiniband/hw/mana/qp.c                    | 370 ++++++++-
 drivers/infiniband/hw/mana/shadow_queue.h          |  22 +
 drivers/infiniband/hw/mana/wr.c                    | 423 +++++++++-
 drivers/infiniband/hw/mlx4/mcg.c                   |   2 +-
 drivers/infiniband/hw/mlx5/ah.c                    |  20 +-
 drivers/infiniband/hw/mlx5/cmd.c                   |  52 +-
 drivers/infiniband/hw/mlx5/cmd.h                   |  26 +-
 drivers/infiniband/hw/mlx5/counters.c              |  35 +-
 drivers/infiniband/hw/mlx5/cq.c                    | 555 ++++++++------
 drivers/infiniband/hw/mlx5/devx.c                  | 184 ++---
 drivers/infiniband/hw/mlx5/devx.h                  |  10 +-
 drivers/infiniband/hw/mlx5/dm.c                    |  82 +-
 drivers/infiniband/hw/mlx5/dmah.c                  |  10 +-
 drivers/infiniband/hw/mlx5/fs.c                    |  91 ++-
 drivers/infiniband/hw/mlx5/fs.h                    |   2 +
 drivers/infiniband/hw/mlx5/gsi.c                   |  33 +-
 drivers/infiniband/hw/mlx5/ib_rep.c                |  73 +-
 drivers/infiniband/hw/mlx5/ib_virt.c               |  12 +-
 drivers/infiniband/hw/mlx5/macsec.c                |  10 +-
 drivers/infiniband/hw/mlx5/mad.c                   |  20 +-
 drivers/infiniband/hw/mlx5/main.c                  | 578 +++++++++-----
 drivers/infiniband/hw/mlx5/mlx5_ib.h               | 213 ++++--
 drivers/infiniband/hw/mlx5/mr.c                    | 466 +++++++----
 drivers/infiniband/hw/mlx5/odp.c                   | 119 +--
 drivers/infiniband/hw/mlx5/qos.c                   |  13 +-
 drivers/infiniband/hw/mlx5/qp.c                    | 624 ++++++++-------
 drivers/infiniband/hw/mlx5/qp.h                    |  34 +-
 drivers/infiniband/hw/mlx5/qpc.c                   | 109 +--
 drivers/infiniband/hw/mlx5/restrack.c              |  15 +-
 drivers/infiniband/hw/mlx5/srq.c                   |  55 +-
 drivers/infiniband/hw/mlx5/srq.h                   |   6 +-
 drivers/infiniband/hw/mlx5/srq_cmd.c               | 124 ++-
 drivers/infiniband/hw/mlx5/std_types.c             |  26 +-
 drivers/infiniband/hw/mlx5/umr.c                   | 253 ++++--
 drivers/infiniband/hw/mlx5/umr.h                   |  63 +-
 drivers/infiniband/hw/mlx5/wr.c                    |  15 +-
 drivers/infiniband/hw/mthca/mthca_av.c             |   4 +-
 drivers/infiniband/hw/ocrdma/ocrdma_hw.c           |   9 +-
 drivers/infiniband/hw/qedr/verbs.c                 |  11 +-
 drivers/infiniband/hw/usnic/usnic_ib_sysfs.c       |   5 +-
 drivers/infiniband/sw/rxe/rxe_comp.c               |  76 +-
 drivers/infiniband/sw/rxe/rxe_loc.h                |   8 +-
 drivers/infiniband/sw/rxe/rxe_mmap.c               |   2 +-
 drivers/infiniband/sw/rxe/rxe_mr.c                 |  14 +-
 drivers/infiniband/sw/rxe/rxe_mw.c                 |   2 +-
 drivers/infiniband/sw/rxe/rxe_net.c                |   4 +-
 drivers/infiniband/sw/rxe/rxe_odp.c                |  27 +-
 drivers/infiniband/sw/rxe/rxe_qp.c                 |   3 +
 drivers/infiniband/sw/rxe/rxe_queue.h              |   1 +
 drivers/infiniband/sw/rxe/rxe_req.c                |  84 +-
 drivers/infiniband/sw/rxe/rxe_resp.c               |  28 +-
 drivers/infiniband/sw/rxe/rxe_verbs.c              |   4 +
 drivers/infiniband/sw/rxe/rxe_verbs.h              |  14 +-
 drivers/infiniband/sw/siw/siw.h                    |   2 +-
 drivers/infiniband/sw/siw/siw_cm.c                 |  29 +-
 drivers/infiniband/sw/siw/siw_qp.c                 |  36 +-
 drivers/infiniband/sw/siw/siw_qp_rx.c              |  13 +-
 drivers/infiniband/sw/siw/siw_verbs.c              |  24 +-
 drivers/infiniband/ulp/ipoib/ipoib_ib.c            |   6 +-
 drivers/infiniband/ulp/iser/iser_initiator.c       |   5 +-
 drivers/infiniband/ulp/rtrs/rtrs-clt.c             |  14 +-
 drivers/infiniband/ulp/srp/ib_srp.c                |  20 +-
 drivers/infiniband/ulp/srpt/ib_srpt.c              |  24 +
 drivers/infiniband/ulp/srpt/ib_srpt.h              |   2 +
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.c     |   1 +
 drivers/net/ethernet/broadcom/bnge/bnge_auxr.h     |   1 +
 drivers/net/ethernet/broadcom/bnge/bnge_core.c     |   9 +
 drivers/net/ethernet/broadcom/bnge/bnge_hwrm_lib.c |   3 +-
 drivers/net/ethernet/broadcom/bnge/bnge_resc.c     |  56 +-
 drivers/net/ethernet/mellanox/mlx5/core/Makefile   |   2 +-
 .../net/ethernet/mellanox/mlx5/core/caps_filter.c  | 381 +++++++++
 .../net/ethernet/mellanox/mlx5/core/data_direct.c  |   8 +-
 .../ethernet/mellanox/mlx5/core/diag/fw_tracer.c   |   2 +
 .../ethernet/mellanox/mlx5/core/diag/rsc_dump.c    |   1 +
 drivers/net/ethernet/mellanox/mlx5/core/en.h       |   1 -
 .../net/ethernet/mellanox/mlx5/core/en/params.c    |   2 +-
 .../net/ethernet/mellanox/mlx5/core/en_common.c    |  13 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c  |   4 +-
 drivers/net/ethernet/mellanox/mlx5/core/eq.c       |   8 +-
 drivers/net/ethernet/mellanox/mlx5/core/fs_cmd.c   |   5 +
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.c  | 178 ++---
 drivers/net/ethernet/mellanox/mlx5/core/fs_core.h  |  15 +-
 drivers/net/ethernet/mellanox/mlx5/core/health.c   |  95 ++-
 drivers/net/ethernet/mellanox/mlx5/core/main.c     |  17 +-
 .../net/ethernet/mellanox/mlx5/core/mlx5_core.h    |   2 +
 drivers/net/ethernet/mellanox/mlx5/core/mr.c       |  32 +
 .../ethernet/mellanox/mlx5/core/sf/dev/driver.c    |   1 +
 drivers/net/ethernet/microsoft/mana/gdma_main.c    |  55 +-
 drivers/net/ethernet/pensando/ionic/ionic_if.h     |   4 +-
 drivers/target/target_core_transport.c             |  19 +-
 drivers/vfio/pci/mlx5/cmd.c                        |   7 +-
 include/linux/bnge/hsi.h                           | 161 ++++
 include/linux/mlx5/device.h                        |  23 +
 include/linux/mlx5/driver.h                        |  12 +
 include/linux/mlx5/fs.h                            |   4 +-
 include/linux/mlx5/mlx5_ifc.h                      |  52 +-
 include/net/mana/gdma.h                            |  38 +-
 include/rdma/ib_cm.h                               |   8 +
 include/rdma/ib_verbs.h                            | 107 ++-
 include/rdma/restrack.h                            |   4 +
 include/uapi/rdma/efa-abi.h                        |  15 +-
 include/uapi/rdma/ib_user_ioctl_cmds.h             |  77 +-
 include/uapi/rdma/ib_user_ioctl_verbs.h            |  27 +-
 include/uapi/rdma/irdma-abi.h                      |   5 +
 include/uapi/rdma/mana-abi.h                       |  15 +-
 include/uapi/rdma/mlx5_user_ioctl_cmds.h           |   1 +
 include/uapi/rdma/mlx5_user_ioctl_verbs.h          |   4 +-
 192 files changed, 8171 insertions(+), 3047 deletions(-)
(diffstat from tag for-linus-merged)

--xXLf/7LKr5JgUMpO
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRRRCHOFoQz/8F5bUaFwuHvBreFYQUCaym81wAKCRCFwuHvBreF
YSiSAP0auxV/tUn19yLZj3vPq9SiCC1wmZe+NmfNWjyVUj7WawD7Bs4KW2m18Rty
abFN1Kf7UoIWrUV4jOzP3BZwN/t+eAo=
=BcdM
-----END PGP SIGNATURE-----

--xXLf/7LKr5JgUMpO--
