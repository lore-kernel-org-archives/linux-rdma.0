Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099351;
	b=oh6qiO8k5/lz1NcJyJOhsRCRArjBnt/OT4br0YTHioOS0tAprgx5mbkoTQXXPO5e8RYP
	 +rhAnhfUbtBRH6vyjJxzyfyxfHXIrJ6SS/sb5HnialntC7UFblEMlblyPWIe+tunxRHRu
	 mbwpAVlvl11BuIM4x+V6WKNgbhDW2Ovm67hiGOOd8ec1a0wY2lFTfZ0wiSHgxYzN9AOwQ
	 jDTlOoFmXY1bkY+UwCQ8L3bsdqrMjDY4/laB3h0vmsP3y90JrrivM0nggMHi8Z4hnWbB+
	 Q6k7yi2rSez5aLRim/EMjv+3gJzV6rd7dIn2PSdZCFugjX6MIfVD/vMUct7tQH5tMNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099351;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p1G8bYLmff+PBVCUFj0q4JArIJT9Y3+Kz0BQwbB6m+I=;
	b=rJYVrgqdy6WIe/PDUveIzIoZ+NsfbR3shTT+L0wUjY4b/AHRlJThy6j7MeJdNVPnKhX0
	 5aZWy2uXBtrZwrDdIPCZ6KS8JCLCJrUfrEX/Hfi29qBO2o2maLRNxnw0XCF2XOKFGJm7M
	 rcVKkk04ERAbHb8BJwvKSaEKGek2PBU7b87TtMsaiC7eKnCtb398KSh5JSQHZ3rxLCImY
	 4NqIJfaTPP1boUbpeZjNf9vZ55rOrCTQarhs07S+SGeb13fTcHXPoaLxb4wZ+ZYhmZID8
	 5tP/4RYvo0km8jLhiFxbkBHoUneUmMtQwjUcW/smRDTWDSGmdt7VNEWwr5GcC+p1WDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=ELBSOYKm;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1936606A31D;
	Sat, 12 Dec 2026 18:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1936606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=ELBSOYKm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797099348; x=1797358548;
	bh=p1G8bYLmff+PBVCUFj0q4JArIJT9Y3+Kz0BQwbB6m+I=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ELBSOYKmIEDYcLGHwZ7JEWXpCQqowyBUGbu83gc2eGwfIVIJwS+AAyRvvf1N/iw/J
	 6X0KwS0Jp63L9zr09kUIrv47k30JpCkRZmZqP6PGFWep1aLSAyhwMKsjmsX638qfgl
	 BSg3v2K8PI5epVGSu71GIr7BRXDkDEYaxqQFXWLNaxgOnWxIz+P+mEDvijYNAMQdVg
	 KyrQ2Ny6W/FpAEHTdZWbZL9dwbInSFACb+K3udO79ftKA7LK6YXeRc0LOl6yP2OYhm
	 /LrlvfkpnDkqdGUSrve6OqLgreLg5+hylMUfqceNXqR/CWWAin5ZJdcjhf3qwYqAg1
	 v95pPlkPkxHpg==
Date: Sat, 12 Dec 2026 18:15:38 +0000
To: "D. Wythe" <alibuda@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>, Sidraya Jayagond <sidraya@linux.ibm.com>, Mahanta Jambigi <mjambigi@linux.ibm.com>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
From: Yun Wang <arsenova@a7snv.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>, Wen Gu <guwen@linux.alibaba.com>, Simon Horman <horms@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, furina.see.fun@gmail.com
Subject: [PATCH net] net/smc: reject CLC ACCEPT with version greater than SMC_V2
Message-ID: <20261212181528.2778191-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 820cf233f6b4be14187c6f11496df9e73cce412c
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

A malicious or misbehaving peer can send a CLC ACCEPT with
hdr.version > SMC_V2 (3..15) and typev1 =3D=3D SMC_TYPE_D. Because
smc_clc_wait_msg() only rejects version < SMC_V1 and
smc_connect_check_aclc() checks aclc->hdr.version >=3D SMC_V2, the
message is accepted and passed to smc_connect_ism() with
ini->smcd_version clamped to SMC_V2.

Inside smc_connect_ism(), however, the V2 setup block is guarded by
aclc->hdr.version =3D=3D SMC_V2, so smc_v2_determine_accepted_chid(),
gid_ext, and first-contact extension handling are skipped entirely.
This leaves ini->ism_selected at its default value of 0, which is the
V1 device slot. On clients with only V2 ISM devices (such as
CONFIG_DIBS_LO=3Dy loopback ISM or any PNETID-less V2-only ISM device),
ini->ism_dev[0] is NULL, leading to a NULL pointer dereference in
smc_conn_create() / smc_lgr_create():

  BUG: kernel NULL pointer dereference, address: 0000000000000060
  #PF: supervisor write access in kernel mode
  #PF: error_code(0x0002) - not-present page
  Oops: Oops: 0002 [#1] SMP NOPTI
  RIP: 0010:_raw_spin_lock_bh+0x1c/0x30
  Call Trace:
   <TASK>
   smc_conn_create+0x392/0x9c0
   __smc_connect+0xcf8/0x1320
   smc_connect+0x1bc/0x230
   __sys_connect+0xc9/0x130
   __x64_sys_connect+0x18/0x20
   do_syscall_64+0xd1/0x4c0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>
  Kernel panic - not syncing: Fatal exception in interrupt

Even when ini->ism_dev[0] is non-NULL, skipping the V2 block selects
the wrong device slot and skips gid_ext and first-contact validation.

Note that commit 277740023def ("net/smc: reject CHID-0 ACCEPT that
matches an empty ism_dev slot") added a check inside
smc_v2_determine_accepted_chid(), which only covers version =3D=3D SMC_V2
and is bypassed when hdr.version > SMC_V2.

Since a Linux SMC client never proposes a version higher than SMC_V2,
reject any CLC ACCEPT with aclc->hdr.version > SMC_V2 in
smc_connect_check_aclc() with SMC_CLC_DECL_VERSMISMAT so the client
sends a CLC DECLINE and falls back to TCP. Leave smc_clc_wait_msg()
unchanged so servers can continue to accept higher-version PROPOSAL
messages and downgrade them to SMC_V2.

SMC-R ACCEPT messages with version > SMC_V2 will now also decline and
fall back to TCP instead of proceeding as SMC_V2. That is intentional:
smc_connect_rdma() passes aclc->hdr.version straight to
smc_clc_send_confirm(), so proceeding would echo an undefined CLC
version back to the peer in the CONFIRM message.

Validated without modifying the kernel in a QEMU VM (CONFIG_SMC=3Dy,
CONFIG_DIBS_LO=3Dy, CONFIG_TUN=3Dy). The reproducer is a plain AF_SMC
client and a userspace TUN peer doing:

 1. create a TUN device with 10.99.0.1/24; the peer address
    10.99.0.2 is emulated by the userspace process itself,
    which reads and writes raw IP/TCP frames on the TUN fd
 2. echo the SMC TCP option in the SYN-ACK
 3. read the CLC PROPOSAL (192 bytes) and reply with a 78-byte SMC-D
    ACCEPT with hdr.version =3D 3, typev1 =3D SMC_TYPE_D, typev2 =3D 0 and
    d1.chid =3D 0
 4. connect() to 10.99.0.2:12345 via AF_SMC; with the bug the client
    panics, with the fix it sends a 44-byte V2 DECLINE and falls back
    to TCP

The fix was tested against this reproducer in the same QEMU VM (no SMC
selftests exist under tools/testing/selftests/net/): the client now
replies with the V2 CLC DECLINE (peer_diagnosis 0x030c0000,
SMC_CLC_DECL_VERSMISMAT), falls back to TCP, and completes data
transfer with no Oops or warnings.

Fixes: a7c9c5f4af7f ("net/smc: CLC accept / confirm V2")
Cc: stable@vger.kernel.org
Assisted-by: DeepSeek:deepseek-v4.1-flash-1017
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 net/smc/af_smc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/smc/af_smc.c b/net/smc/af_smc.c
index bfc0c7e71a12..7f97bbda4c59 100644
--- a/net/smc/af_smc.c
+++ b/net/smc/af_smc.c
@@ -1504,6 +1504,9 @@ static int smc_connect_ism(struct smc_sock *smc,
 static int smc_connect_check_aclc(struct smc_init_info *ini,
 =09=09=09=09  struct smc_clc_msg_accept_confirm *aclc)
 {
+=09if (aclc->hdr.version > SMC_V2)
+=09=09return SMC_CLC_DECL_VERSMISMAT;
+
 =09if (aclc->hdr.version >=3D SMC_V2) {
 =09=09if ((aclc->hdr.typev1 =3D=3D SMC_TYPE_R &&
 =09=09     !smcr_indicated(ini->smc_type_v2)) ||
--=20
2.56.1


