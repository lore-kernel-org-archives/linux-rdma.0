Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.78
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797980829;
	b=qBakBjRUYDJ+AH/QYmE1TnZuzR6C5mwN+o50FByJvyRYVcrM8E7U6jMFJmBRi9f6/zES
	 EMCIsUALV6lHz5ciGA6tkpQn+8t7Vr8dhHyuh4QVe7Xu9jf5HZS286mvwGYhNb71DksOu
	 50aV8jh6CYAeXyoZ02J3sASDcQi6ogdet6cyW+SuureXqiIT+JNNTra44UJq5cSOlaRV3
	 EEsR5HlYaG7FqcpBszp5nQykdJVd6v9truBjzMPh5iOKB4Zc6psIXWKI/Wg6rNkeRVUxN
	 5YJUlCk2ZYVrQA5omRFagEQkcMDlDez0L+cuVExF0WiwS+5TMPNbhQ+tYUfGqghXu8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980829;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=bE33V5+94KNl7G4HOm30z//ikp9iteIUW4k0J1UafBc=;
	b=t3sU+FVaza0vFgnjB/YaoJUw9a1Nyd5A3gBN9JKPH8lM1Ci6yfMP0sTt/hBGLxW/NGFF
	 bFVKkdQ0jD/ckXHjRrQOrPeMOYJMJvL6//06jRwf5d3trA47+hPgLYppEmT0qn+lZFg1z
	 D9r7EzzfUazvBj5zjVhfcljahyYB6CvKhMsPFXCCCoWFjUdp88sMEeptwm9uQ4WzSyac1
	 akqtnIDVlLCqI1+v8xXC3QZkVoL9ZA9+BJqfl+xhmvt+1ePLGVNQtQU4TygPW/sZ/LVPQ
	 RtWodr6dr5TUAtss/nEtF63ULg6TZULFwAnXoxQGL6u9y81Ok0GsS0VQkf7GSMl9Pdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=microsoft.com;
	spf=pass smtp.mailfrom=microsoft.com;
	dkim=pass header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=LiRAU5Ny;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.78
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11021078.outbound.protection.outlook.com [40.107.208.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE9A606A31A;
	Tue, 22 Dec 2026 23:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=microsoft.com header.i=@microsoft.com header.a=rsa-sha256 header.s=selector2 header.b=LiRAU5Ny
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q1sZx8WNzi/uWO/fs32uDF1b4FlEscd54p0xwMhz55aSkXzKCRYuIUANWZiKNXPjaV+UizCupTRkVCRP2cf4ln5a3UYmYlgy88HSvLhLev6V9FOScXYOTbDwyZUFJ4CN6nqLlawBqlImj+R0swNWWocWSU8mv8VLWVza9NdIIWGMASBaeubSG+NwQepFczwi0Q0IVgBK0uNWqHKccaoxtMfs45AK8zZBo78FBQrxCVu2v5R7AkB5o02Ix+c0luvYcXB6E+K6s2FLmAfjIfk+7fik9Kk9aHtducJieYCMGw6+rfsWi4HNKZeyDwt9aZtJw9+93sg8NSzWpbhomqQY0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bE33V5+94KNl7G4HOm30z//ikp9iteIUW4k0J1UafBc=;
 b=bAETev8N6bthUxWfNip5CSEPL5XV5ANhvcSrSZgAcn79skwZRZnjgb5f6shdLcDNMmW0v97qJJWp9reWTbfxfh8GYDUBkhCBRDzicOGtUSdYMMUGgda+Bj3Gxb+a95wImDszz17mPRdVBwPeGex7s89PzKVw4qtQJtt3ioRGuolsf98xjNnFalifl/orIKXRv+Wc6epzOv+JCwkZyaK7Fazst9uHUnzE6HkmEXSN1rOBzhnhCNo5yNTp8RCXC1ZXJ2A6QMT8X7uMnLkmpJzTrxq17REBwpCpi4z4pa07sDWOkuzBITa64xfhiYd8j4Vy2fqXfUwINCpyVoZIxxJ/yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=microsoft.com; dmarc=pass action=none
 header.from=microsoft.com; dkim=pass header.d=microsoft.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bE33V5+94KNl7G4HOm30z//ikp9iteIUW4k0J1UafBc=;
 b=LiRAU5NypJjZGfmFfHfh9XHVCUVcANJ7HbE2NMEkS5GO1nLV+ZPpzSR1l9+txgMTyQ8arbIlgua0PtXkphZqG5A8wLMfU33gKiohxePF2JxYe5KGVRTINsmNu3+sPxny9778m1472yO24SPRliZ4hL+4UCy4ww+LtiaVOOk00fw=
Received: from DS4PR21MB5909.namprd21.prod.outlook.com (2603:10b6:8:2ee::12)
 by DS4PR21MB6701.namprd21.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 23:07:04 +0000
Received: from DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad]) by DS4PR21MB5909.namprd21.prod.outlook.com
 ([fe80::ef4d:24cc:4225:c0ad%6]) with mapi id 15.21.0779.000; Tue, 22 Dec 2026
 23:07:04 +0000
From: Zhiyue Qiu <zhiyueqiu@microsoft.com>
To: Leon Romanovsky <leon@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>
CC: Konstantin Taranov <kotaranov@microsoft.com>, Snehal Sanghvi
	<snsanghvi@microsoft.com>, Wei Hu <weh@microsoft.com>,
	"linux-rdma@vger.kernel.org" <linux-rdma@vger.kernel.org>,
	"linux-hyperv@vger.kernel.org" <linux-hyperv@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: [PATCH rdma-next] RDMA/mana_ib: Support atomic operations on user RC
 QPs
Thread-Topic: [PATCH rdma-next] RDMA/mana_ib: Support atomic operations on
 user RC QPs
Thread-Index: AQHdie+PrK6U0UxBYE+4Z4hAxf9FXQ==
Date: Tue, 22 Dec 2026 23:07:04 +0000
Message-ID:
 <DS4PR21MB590949A0FE97331F96D7DF6FBE58A@DS4PR21MB5909.namprd21.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=microsoft.com;
x-ms-traffictypediagnostic: DS4PR21MB5909:EE_|DS4PR21MB6701:EE_
x-ms-publictraffictype: Email
client-request-id: 669785bb-1416-4189-bd0a-8a422204f04d
request-id: 4f3438ad-c26f-4414-82f8-08df60804b79
x-ms-office365-filtering-correlation-id: 4f3438ad-c26f-4414-82f8-08df60804b79
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|56012099006|11063799006|6133799003|38070700021|18002099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261021135927099003|7146999003|10067099003;
x-microsoft-antispam-message-info:
 hqEs7foKcO87cv2nl8+sXV1lip9j3KRXMDIQGarU4cyWBy7r6H3sJ0AnzqAjGH3PpsF2GCMN0j9C6QDtj1t4INe05QXFEY/UqDULjG85NJ02n4YI9cFhUuFRP7f5UT3hKo1N+RnD+i1jF+npelZPltZ3ozj274zRlfdAe6Zlfav+w++iILkUo2UnYL5ZCSX629g9/AuL7wJmluBWf1CrLwx3eximltAW5TtAxlDaewaO/JJsw0EYl/9SpwJOuqBkAAkS8RMt/qnRSwftC3g2thvv0Aritplg3lGJnMR3YmWTn6rUoqe3biKuEBv69nQ8eU6IZUraHnc/an3Uju8uqP0XbLtqIRKlufxAeN+2rOLCU8WGfFzL3Pqd9+LNZErTLLxiacAHFMK5+JaA5QWQwlHo9l6H9szyFWvHYJE4T/nnYPxKKIxRxeKgLv2+7KPjySL3WmDWVtqX1pZO610hhSEKqsuzDhGDS4zfV0Q2uSNlEI/kMdtd8OmD3DMFVBITunMf0OpVC8FHQZPtb0mNBkMzs0nohINKH820ymY+yCFrofrwlLYltIgoB0tHI0pFxucW16FRVS0lKgMK/FKC2oEiUljXTTv/Rz36x8PkXsTqehdZT4bDck180PInTwWBEZlUsKQD8cfRjuWymTFZCqSEc/oGU9vemJOC541osJjCL/kHGVmNE1yPJ9O+byHX7LLtZ7M3FhgTSluMjyBjGTRJIje/UDScwtI1+W5g5Xs=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(6133799003)(38070700021)(18002099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021135927099003)(7146999003)(10067099003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?YHE+2DclTTjjE2CaWUQd8BAJ2E8T11oDwtdjNBKFYgM8wJfb7LdGzb3OHrR4?=
 =?us-ascii?Q?AWqJJ6HfdKAJqZOa5L7+QdOverz3IHWjH8rVKzZ48W2DiFmDgLY72g9qlarf?=
 =?us-ascii?Q?Rd2Y0Res4BqYbAPcBrZm+yX5if6UxE9YRSCeqsPdoPpTxemhHIjxypXfuh1r?=
 =?us-ascii?Q?z6mCdSP28xQReNI12I5FPu3+y9DC+G7XiZMADZp/AwPTcRt8xqdlt7i04MMd?=
 =?us-ascii?Q?C2TaI7X3Em1pgsxi7HtrBZQU0CIuxZt5JPFJ0wA+JGEvqkBQmoRWS7zOd+i/?=
 =?us-ascii?Q?ikELTM1x3pGD8VDaF5kYuCzNQ7l+SwyqY/4APvbXFWFueCWVJ1y8UxAhTzGH?=
 =?us-ascii?Q?ZjlMObbb51dsWj5kYSZIlRINxbw2tR9A8AUwovr368ksqoe2tLZN8yfJj/te?=
 =?us-ascii?Q?zdWsGOTMm+Q2ZJvq88nO5KRpbWIMURAxItRIdeQV9VX0ikgwNZmmC/a+Zxh4?=
 =?us-ascii?Q?SfA5c63ASB1DzvDai9sfab892VhoW9KpXM6HM2cOGMWIQcgYOe+bRdKF6YWd?=
 =?us-ascii?Q?ayQKOTaE/JdMe29zOMm5TDiQ74zcmUCL7ncZTCt9JUHo6JE80RwcQXh/C+Qa?=
 =?us-ascii?Q?vzJjOpRMQm02wantz2F8akDwWA9/eBwyGsv/Wtibnt2I9QYAJ1J0Bcf1Rvko?=
 =?us-ascii?Q?L4gEcKt/evJjgKb2kKQMrLxAbvwNCdzq5bFybPLzBSDlbyD8NVYIfembBbpg?=
 =?us-ascii?Q?aNADlZzae1JJ9H+KeJfAuerA0eNC5b0jJxVDwWRbp/lBc+TAdYDqyNzrh6dn?=
 =?us-ascii?Q?3PGXqwZPBwJZH5c4Tbt7BEMGGtV+knKFa2zKc4TyQiD+E88fMoTrIsWejxCO?=
 =?us-ascii?Q?oqCg+mnTINNszKJSIeOeL2dOTBg2N/qv9OYF65LAv0Xdy2SAUQaW02+d50YO?=
 =?us-ascii?Q?6cArTGS2JrbiPUH5W/8+3FJCmpNovQqXz+5dvwYEx0SZmWbaCvPp799+eKyK?=
 =?us-ascii?Q?HJwY5KhKg6x7wvGRTo1r44ofIFEG2O/4irybCnHHS7vNpMOi1mU/6koUii2o?=
 =?us-ascii?Q?5CIDizapyxmBMMmlp+NuwXeDs+4Q+osUwuFytU5BaoUm9DOkrFqbYRkCZH2d?=
 =?us-ascii?Q?bkJQF/+E/qbSQ2OPq0gdHnWWynfYabA+S0p2JVSwfwsJEjTXXhrxPZEkeQDh?=
 =?us-ascii?Q?tlbQcCQqSvNFRNY9sO9m1njHZC41ZWlTNDqz33w842rrid2UiSRsP6tSvQH/?=
 =?us-ascii?Q?/NCsqlgzTUa/Q0Dn2X3vUZ4MP1eWqkFN9stHmcTSx2tc8wekjhqqVilFR4Bm?=
 =?us-ascii?Q?0qIAe35xE/+2CzMK92lVC9kcy293Sk8lx/+ss8H6Nw8TAndTuQejBHMVBmgm?=
 =?us-ascii?Q?LCrPNTA4ydqbOcyguTujd1U9h3w/+2yFIA1JLI4is7a+oJwQQBslMBc74zXt?=
 =?us-ascii?Q?lf1iOAutUeN+A/+Hcj8oolyLrVkb/2Pw7ACu+rJekTZbaeni5Is/aIPP5NFn?=
 =?us-ascii?Q?PawbuD3Ctif6vXsmd0H9CeYMOrFotUkS55ex698t9kki7fO0AICI3FFoJQYM?=
 =?us-ascii?Q?fm16BCw1x9DhBluFMJxaSBs6UF214E1hvuqSEUDzZMhFmN9ui/2tYTP4jctW?=
 =?us-ascii?Q?PkyGh1wOjdftwVJ5dvtVYILkI3dXMhy8M/av10yDXgvKryaYl+PanNE4N/N+?=
 =?us-ascii?Q?disaXXaMgb3oXfTRjPN1WBqGXUaR6kcJIA8LlLiZ3WAjXHrlMg8k3TXNb7Yl?=
 =?us-ascii?Q?l+bT6w=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: microsoft.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR21MB5909.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4f3438ad-c26f-4414-82f8-08df60804b79
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 23:07:04.7936
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 72f988bf-86f1-41af-91ab-2d7cd011db47
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: k1+6in5IScP8Jkxg+jeLtKMBySJJStq2p1onnrjhr9gDx25NdEJ3CyFyLgweZL8V3jwyCGDkog5kwifJY3eaTg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR21MB6701

MANA devices can execute 64-bit Compare-and-Swap and Fetch-and-Add on
RC QPs. Enable them on user RC QPs, where the provider posts the atomic
work requests.

To answer a retried atomic request without executing it again, the
device keeps each atomic result (the original value and the PSN) in a
per-QP Dedicated Atomic Response Queue (DARQ) in host memory. The
provider places the DARQ at the end of the responder send queue buffer,
which the driver already pins and registers, and the firmware validates
the layout, so no new kernel allocation is needed.

When the device has atomics enabled, set MANA_IB_UCNTX_ATOMIC_ENABLED in
the ucontext response so the provider sets up a DARQ, and report
IB_ATOMIC_GLOB in atomic_cap, since the device executes each atomic it
receives as a PCIe AtomicOp on host memory. Add the MANA_IB_RC_QP_DARQ
create flag, which the provider sets for QPs with a DARQ, and pass it to
the firmware as MANA_RC_FLAG_DARQ.

Reviewed-by: Konstantin Taranov <kotaranov@microsoft.com>
Reviewed-by: Snehal Sanghvi <snsanghvi@microsoft.com>
Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>
---
Corresponding rdma-core userspace implementation: https://github.com/linux-=
rdma/rdma-core/pull/1887

 drivers/infiniband/hw/mana/main.c    | 5 ++++-
 drivers/infiniband/hw/mana/mana_ib.h | 2 ++
 drivers/infiniband/hw/mana/qp.c      | 6 +++++-
 include/uapi/rdma/mana-abi.h         | 2 ++
 4 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/hw/mana/main.c b/drivers/infiniband/hw/mana=
/main.c
index 75403e6bdfcb..146b599fd588 100644
--- a/drivers/infiniband/hw/mana/main.c
+++ b/drivers/infiniband/hw/mana/main.c
@@ -252,6 +252,8 @@ int mana_ib_alloc_ucontext(struct ib_ucontext *ibcontex=
t,
 		ucmd_resp.comp_mask |=3D MANA_IB_UCNTX_RC_SQ_POW2_SUPPORT;
 	if (mana_ib_ece_supported(mdev))
 		ucmd_resp.comp_mask |=3D MANA_IB_UCNTX_ECE_SUPPORT;
+	if (mdev->adapter_caps.feature_flags & MANA_IB_FEATURE_ATOMIC_ENABLED)
+		ucmd_resp.comp_mask |=3D MANA_IB_UCNTX_ATOMIC_ENABLED;
 	ret =3D ib_respond_udata(udata, ucmd_resp);
 	if (ret)
 		return ret;
@@ -651,7 +653,8 @@ int mana_ib_query_device(struct ib_device *ibdev, struc=
t ib_device_attr *props,
 	props->max_qp_rd_atom =3D dev->adapter_caps.max_inbound_read_limit;
 	props->max_res_rd_atom =3D props->max_qp_rd_atom * props->max_qp;
 	props->max_qp_init_rd_atom =3D dev->adapter_caps.max_outbound_read_limit;
-	props->atomic_cap =3D IB_ATOMIC_NONE;
+	props->atomic_cap =3D (dev->adapter_caps.feature_flags & MANA_IB_FEATURE_=
ATOMIC_ENABLED) ?
+			    IB_ATOMIC_GLOB : IB_ATOMIC_NONE;
 	props->masked_atomic_cap =3D IB_ATOMIC_NONE;
 	props->max_ah =3D INT_MAX;
 	props->max_pkeys =3D 1;
diff --git a/drivers/infiniband/hw/mana/mana_ib.h b/drivers/infiniband/hw/m=
ana/mana_ib.h
index 90e767d323fb..62faaca9cd56 100644
--- a/drivers/infiniband/hw/mana/mana_ib.h
+++ b/drivers/infiniband/hw/mana/mana_ib.h
@@ -339,6 +339,7 @@ enum mana_ib_adapter_features {
 	MANA_IB_FEATURE_EXTENDED_WQE_FORMAT =3D BIT(9),
 	MANA_IB_FEATURE_RC_QP_SQ_POW2_SUPPORT =3D BIT(14),
 	MANA_IB_FEATURE_MULTI_PORT_GSI_SUPPORT =3D BIT(15),
+	MANA_IB_FEATURE_ATOMIC_ENABLED =3D BIT(18),
 	MANA_IB_FEATURE_ECE_SUPPORT =3D BIT(19),
 };
=20
@@ -453,6 +454,7 @@ enum mana_rnic_create_rc_flags {
 	MANA_RC_FLAG_NO_MMQ =3D BIT(1),
 	MANA_RC_FLAG_FIXED_SIZE_WQE =3D BIT(3),
 	MANA_RC_FLAG_MSN_IN_WQE =3D BIT(4),
+	MANA_RC_FLAG_DARQ =3D BIT(8),
 };
=20
 struct mana_rnic_create_qp_req {
diff --git a/drivers/infiniband/hw/mana/qp.c b/drivers/infiniband/hw/mana/q=
p.c
index ae61bc3883e5..b42fb546fa36 100644
--- a/drivers/infiniband/hw/mana/qp.c
+++ b/drivers/infiniband/hw/mana/qp.c
@@ -622,7 +622,8 @@ static int mana_ib_create_rc_qp(struct ib_qp *ibqp, str=
uct ib_pd *ibpd,
 	doorbell =3D mana_ucontext->doorbell;
 	flags =3D MANA_RC_FLAG_NO_MMQ;
 	err =3D ib_copy_validate_udata_in_cm(udata, ucmd, queue_size,
-					   MANA_IB_RC_QP_FIXED_WQE | MANA_IB_RC_MMQ_CREATE);
+					   MANA_IB_RC_QP_FIXED_WQE | MANA_IB_RC_MMQ_CREATE |
+					   MANA_IB_RC_QP_DARQ);
 	if (err)
 		return err;
=20
@@ -656,6 +657,9 @@ static int mana_ib_create_rc_qp(struct ib_qp *ibqp, str=
uct ib_pd *ibpd,
 		qp->rc_qp.wqe_size_in_bu =3D wqe_size / GDMA_WQE_BU_SIZE;
 	}
=20
+	if (ucmd.comp_mask & MANA_IB_RC_QP_DARQ)
+		flags |=3D MANA_RC_FLAG_DARQ;
+
 	err =3D mana_ib_gd_create_rc_qp(mdev, qp, attr, doorbell, flags, &resp.ec=
e_options);
 	if (err) {
 		ibdev_err(&mdev->ib_dev, "Failed to create rc qp  %d\n", err);
diff --git a/include/uapi/rdma/mana-abi.h b/include/uapi/rdma/mana-abi.h
index 5149bd45ba73..be7512c80f88 100644
--- a/include/uapi/rdma/mana-abi.h
+++ b/include/uapi/rdma/mana-abi.h
@@ -51,6 +51,7 @@ struct mana_ib_create_qp_resp {
 enum mana_ib_create_rc_qp_flags {
 	MANA_IB_RC_QP_FIXED_WQE =3D 1 << 0,
 	MANA_IB_RC_MMQ_CREATE =3D 1 << 1,
+	MANA_IB_RC_QP_DARQ =3D 1 << 2,
 };
=20
 struct mana_ib_create_rc_qp {
@@ -123,6 +124,7 @@ enum mana_ib_ucontext_support {
 	MANA_IB_UCNTX_RC_EXT_SUPPORT =3D 1 << 1,
 	MANA_IB_UCNTX_RC_SQ_POW2_SUPPORT =3D 1 << 2,
 	MANA_IB_UCNTX_ECE_SUPPORT =3D 1 << 3,
+	MANA_IB_UCNTX_ATOMIC_ENABLED =3D 1 << 4,
 };
=20
 struct mana_ib_alloc_ucontext_resp {

base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
