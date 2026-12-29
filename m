Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580838;
	b=2Y5ils7zOWoSAeMNJ0JP/8lVEEvecEPXnf8lyCvktFJWAD0DCF22Eno6ZGP3u119wn7t
	 JjwENFeqVrvf+RUFhdBykMovh4OclfWrNed2LG998mEGvm+qZkEzP14gWKZPs2XLMQM8Q
	 BVLYi5DO8jQc0tX44xsmXVp7Fj2B9FUd/uUB9iNTT8dI2vllRaE+Dmc1cleTAyZ50288d
	 6iCbeY83DYfgwXoDGn6ke75w2UTKafaZl/mLNNbcTiNyyQc2HVZwximR+HCPvuXQ/R0hZ
	 lhW1SBrrZZd1HVldf36dc9QSyU0ADh2o9aHo5Kb8fUTGTvYXsB64KGaeis8+IjsBbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580838;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zb7unHwZhZktt5Dp/T5iIFvdSyFy+Tmzto0HnWkk4UM=;
	b=RCOWA37Fs6O/w7G1hYzxaVG4lYPHWzZ0wLxO5ct5UEqEyUWO1TYHCqWafnklxJGhD4Ac
	 8N8JST4zEiNUXlgZWmrS/gbIfbDgjke6JEnOqRzhbE1DmbxwNj2k+eWHri7HjGwwSKY8w
	 Nd80wTOXSnnganxIo6C6v/1aPY/y+veEYTFdVr44JGyXQBAioVCDJzZVyOLoDFoVb3Rmm
	 DlBNN/BjOPfiRjppRFlgerznsrdFyiKk9TyjnFDdM7blPOFUXH/kDDjOBajcJ3uthBP5H
	 g8T0Er9/tcCKPh1vw0ffN2ACuZ84BQqVWCY3/q+tWEGIHWKJHqAzhNl+REaqdEgeFmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Z6Wdrmhq;
	arc=none smtp.remote-ip=79.135.106.27
Received: from mail-10627.protonmail.ch (mail-10627.protonmail.ch [79.135.106.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E888606A31F;
	Tue, 29 Dec 2026 21:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E888606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Z6Wdrmhq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798580832; x=1798840032;
	bh=zb7unHwZhZktt5Dp/T5iIFvdSyFy+Tmzto0HnWkk4UM=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Z6WdrmhqFjaZe9/3voJbFBXOTBkNo8znwtzRs99s9iDbXBJ0ExE8BNeYdyUfKu07S
	 bWhpslpM4iFn5kWpJZycINjDkQap2k/610I+EPBZX+uVuxIJTUOSUZE5y/i8/RgmDd
	 vbQmlPiw0r4eGCUIIP/x30LE058x+z/xsiPff0b7tESfG8Mj4eQCaq4hgV/ZLWBXs0
	 NDUGqQmWTrQ/q359TdBQ/QDv6MHDsrmu3lwtFwRfAbFImSwbk0BUOSBHjOeUdk5bdk
	 ZE4aTIuWYqpjkbQhtTdNm+rK5XHCifcWSe3MgwzL3KywCplzNs6/FiWVZbD5QecxI3
	 WyyErwGQlGI8g==
Date: Tue, 29 Dec 2026 21:47:07 +0000
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] IB/mad: Skip RMPP receive processing for non-RMPP classes
Message-ID: <20261229214701.66060-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 815e711b44e97209e552f02b273219b5b5ceb371
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

find_mad_agent() routes a response MAD to an agent using only the high
32 bits of the TID (hi_tid) and does not check mgmt_class. Agent
registration and ib_post_send_mad() both reject a non-RMPP mgmt_class
for an RMPP agent, but ib_mad_complete_recv() calls
ib_process_rmpp_recv_wc() without checking ib_is_mad_class_rmpp().

The is_kernel_rmpp_data_response() check from commit d2e52d610b9b
("IB/mad: Drop unmatched RMPP responses before reassembly") only covers
RMPP-capable classes. A remote peer can bypass it by sending a response
with IB_MGMT_RMPP_FLAG_ACTIVE set and a non-RMPP class, such as
IB_MGMT_CLASS_BM (0x05).

A DATA segment of this kind with FIRST set and LAST clear reaches
start_rmpp(), which adds a struct mad_rmpp_recv to agent->rmpp_list.
The entry holds a receive buffer and an ib_ah until the 40 second
timeout work on port_priv->wq fires. The peer controls the low 32 bits
of the TID, so there is no limit on the number of entries.

In addition, ack_recv() and nack_recv() allocate the reply for these
classes with a 24-byte header, so writing the 12-byte RMPP header
overruns into mad_send_wr->mad_list.list in the same allocation. This
is currently harmless because ib_post_send_mad() returns -EINVAL before
mad_list is used.

Check ib_is_mad_class_rmpp() before calling ib_process_rmpp_recv_wc(). A
response with a non-RMPP class cannot match any request sent by a kernel
RMPP agent, so it now takes the existing unmatched path, which frees the
receive buffer and drops the agent reference.

The missing check was pointed out by an LLM while studying
CVE-2026-68425, and this patch was drafted with LLM assistance.

Fixes: fa619a77046b ("[PATCH] IB: Add RMPP implementation")
Cc: stable@vger.kernel.org # needs commit d2e52d610b9b ("IB/mad: Drop unmat=
ched RMPP responses before reassembly")
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---

Notes:
    Tested in QEMU/KVM on v7.4-rc7+ (741be8d29b7e) with CONFIG_RDMA_RXE=3Dy
    and CONFIG_INFINIBAND_USER_MAD=3Dy, using Soft-RoCE (rxe0) and ib_umad.
    Read-only kprobes were placed on ib_process_rmpp_recv_wc(),
    ib_create_send_mad() and ib_post_send_mad(). I compared an unpatched
    kernel with one that has only this patch applied and no other kernel
    changes.
   =20
    Without this patch:
    - Two class 0x05 responses with IB_MGMT_RMPP_FLAG_ACTIVE set both
      reached ib_process_rmpp_recv_wc().
    - This led to ib_create_send_mad(rmpp_active=3D1, hdr_len=3D24), and
      mad_send_wr->mad_list.list was overwritten before ib_post_send_mad()
      returned -EINVAL.
   =20
    With this patch:
    - Both class 0x05 responses skipped ib_process_rmpp_recv_wc() (no kprob=
e
      hits for class 0x05) and were dropped. dmesg was clean.
    - A two-segment SA (0x03) RMPP DATA response matching a sent request wa=
s
      fully reassembled to 456 bytes and delivered to a userspace read().
   =20
    A standalone reproducer is available to the maintainers on request.

 drivers/infiniband/core/mad.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/core/mad.c b/drivers/infiniband/core/mad.c
index 8124e0b5a87d..9cd83dd4b1f1 100644
--- a/drivers/infiniband/core/mad.c
+++ b/drivers/infiniband/core/mad.c
@@ -2081,7 +2081,8 @@ static void ib_mad_complete_recv(struct ib_mad_agent_=
private *mad_agent_priv,
 =09=09}
 =09}
=20
-=09if (ib_mad_kernel_rmpp_agent(&mad_agent_priv->agent)) {
+=09if (ib_mad_kernel_rmpp_agent(&mad_agent_priv->agent) &&
+=09    ib_is_mad_class_rmpp(mad_recv_wc->recv_buf.mad->mad_hdr.mgmt_class)=
) {
 =09=09mad_recv_wc =3D ib_process_rmpp_recv_wc(mad_agent_priv,
 =09=09=09=09=09=09      mad_recv_wc);
 =09=09if (!mad_recv_wc) {

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
--=20
2.98.0


