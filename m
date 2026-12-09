Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785279;
	b=THszlhW0SVrSbjdY+rxVEy334bEX/NtKvuD352qqmUTIDIXBAKbP5t0FW22u0XsBIKvb
	 +dhG65QSkYpG0mhBcjFNyRQ4cDx0s3hJzqq3ke2eUp8m+2wqjDBSURuVEw+HsWsM9Ytqb
	 kZsO+18kKj/7y6xh5MT5kT+hQrk/K4aYKLPdW4gmHEWK0MI1pBcTpexkNk4lIsHddo/G5
	 gPPMvHwlkV/3Jz2Hm4HVC9U3q9UIIu0DmDq16bVYsMDbHulqEXa5rlxMx2EMBEO20chm3
	 52Uio/Tlcba02yDakRjO+hfUyEITxGw17YLo3ja5cc/PuZAVTDTuAJ+OH/FzFqGTmuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
	b=baRZqSIB+fepnGjGbvntlu2wGY0KdkJS0Q4nCd0BEJgb0A4cJijAUbWMwdHhntnwcIPe
	 J/j2MhGfFVyv0p8paE62CeSSFmsls/2CTyIb+/CNzMTnBEw1d9O2s0IWuAlJH0hxhe1um
	 jrl87Og8EoBSUBYHNnY/dvUhukY02IBYIWrRv5lXLs3u/Lja37PwmEC3Y9TIxxElJ0XYZ
	 7VWeS8wdGx4K3dOda5pjYXOWDVdINIAm97X2EtjY2HvtqPrjljiqwCHNtr2dqmvqoDReg
	 5BOK5s/49TGk26SKlkkJUoCAQGLrBaEFJeGw+J0gVFhJVEm+TXstneQp6bpRXGNZcsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Cv3Rmqk0;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574FC606A320
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 03:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574FC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=Cv3Rmqk0
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so296142f8f.3
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 19:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796785277; x=1797390077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
        b=Cv3Rmqk0QcIvP5MmFPaJINJO04zCzOyLzltVyMtP7pdGzsatJB7Mvg6cjlEyi52pOL
         aXwUACepu/gESS8aTHj8ax3+KIa9wqGJr3MFehUCW8/rV6ImPT59F/kaKAKUX8KI+s2w
         uBJnwurG7kN1zMMMxeNEZmrUUcP6DnV8Dl4fVxM7K/PR8Z2PdJa9jLBGNj2sUKYZfWMc
         9W4VQ55E2l8+HG/TRjbowtEurbK85OiKUK5E07FEWx8fkwfKdQAtT/qWU0atFAfmGG7W
         qAVy0b1pL5KMtQEmLvTTivx2MClO5e3mlT1qft0OfZSEiA8QEUwJzSaZkuWcg2PGM4e9
         W1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785277; x=1797390077;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UA6n2xQKlMIkto1oRe+TKGSTPvzIhe0Mm2OO+uhDnnA=;
        b=svoZESf0lbaJsTWXi7mdDFbHjtDG1lGgGCRHcnjVd62Jq25iPSkUzfdcHPqbAqze5S
         gec1wl2uObAR2CbcnvkfkMl90soD3yOhr9Mke1/X1g8wzY0T5MTzwd5FGulNiww+YQAo
         IUsKCadFYS+eWpYH6Q3LDvGPDfd40mMRv425cpD1JaYdEswLTMO381jdKoYSodgbqCPK
         i3JW2KMstIysEsdDXqUPHicKq0WNysJWaPbmEDW+67GyXY5A7kvkOLIqe6wuvuN5pNTs
         rLWFr1cKFLnp5MFAaiEUiCt6eRm+PVnHkVhi81+jGyaGhHURRqpK1sW7Z806isH1fCGc
         xCYw==
X-Forwarded-Encrypted: i=1; AL+hErHbh+FbIvVcGDagoOyM/xZt/apbTeC6sRuseMaQbq7grESal5qYd2WLtBuBYQ/uH44tC7tnLGFM7Dt1@vger.kernel.org
X-Gm-Message-State: AB4q+uHrf1x/8R0c0QbYqtaqRIjyK2E98xApn/NsommM1DqncYXbp37m
	ptZ8darEa8W8/chfYUcOX4rJ75u5Bgxdq/pz3lElEpiDT+xrEPTP6Np/dir7ENi+IzE=
X-Gm-Gg: AZFdTZdABgHS+lbMKr4LUtJdWarrZyMhv1x009I7JxqMkVzy+tXvAs8gbmMSYjgo3UA
	Y7yguj299TiHZ13C0T7MBst3XBKboHNo8Neq2hMD7eO7duDi4McHKu5GpMYop3H1wxeEWSWu8bP
	SKIGs9/jJb0EpkKJdK18ljU2DNNj5h+0U+8VxyS5juPHaSsQe3nbYUBH9ZB5XmTV6ZuNIrNRGEB
	UKN/oIN9SlZv7Dd37uDKfIA+JgMdKKscAJmznO+G4+Tq98P7EdflVhPP+ag6Rq7oDjyrMDnfdIE
	u0oBqVvje59UmPnef8LVOa2kAEpQ4MmrQbXHtXe2aulJ9SciUT5nO16bvOLfmLvYDmo1EuKgeE7
	WYkGWMXU5f+ceFL90qnQsKa4HeKmKZrD/i2kGjCi+sKPS2he6A38XYPV1fYg1EL4TLxJdy4Y4RA
	CJh0ifp44IiZSmntUBLo/G6bCiT6jIAHsqde++e8Th7Q/z3xxgHLz0tWZv2xoN61EvFQICQD7+N
	g52ONdSf5M7MTx7y1iYBtDpt7/ISCxD0q9l5x9OMPvoRwq9+OV/gvXuLJSuNMfKzjTxT5N1qiN4
	BLxBplsX4KFJYRZb2ldNPSa5joYNlCtymezWF0E1+jk3uuzJsWzaH2gTvgBstY0pJP5HpasCUI9
	WLz3vDa2UQ0R1bn5KiYCmsMoVlXuLs3Eca/U4/8rWyZnG+E6FkI51Hj01zuG+GdTc8CMhH5avgr
	bO0NGn0T2e+zo6ieWRwVxzlskjEg==
X-Received: by 2002:a05:6000:40c8:b0:498:1a65:50ce with SMTP id ffacd0b85a97d-4e0466ffd73mr2653652f8f.22.1796785276658;
        Tue, 08 Dec 2026 19:01:16 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671642sm2846664f8f.26.2026.12.08.19.01.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 19:01:16 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
Subject: [PATCH v2 0/3] scsi: target: iscsi: fix Text continuation handling
Date: Wed,  9 Dec 2026 02:55:39 +0000
Message-ID: <20261209025542.89773-1-tomas@solveintelligence.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Text Request with a valid Target Transfer Tag continues a SendTargets
response that did not fit into one Text Response.  The target matches
it to a command by Initiator Task Tag alone, and that goes wrong in
more than one way.  This series fixes the ones I could reproduce:

  1/3  The request is accepted for any command with that tag, in any
       state, and also a second time for the same part.  A discovery
       session, which needs no authentication by default, can use this
       to make the TX thread free a Text command twice, or use it after
       it has been freed.

  2/3  An initiator that follows the protocol crashes the TX thread when
       the reply to SendTargets=<name> needs more than one part, because
       the text of the request is freed when it is continued.

  3/3  Every continued part leaks the buffer of the previous one.

Changes in v2, after the Sashiko review of v1:

 - Patch 1 no longer requires ISTATE_SENT_STATUS.  The TX thread sets
   that state only after the part has been sent, and isert only in its
   completion work, so a request arriving earlier was rejected: on TCP
   the connection was dropped, on iSER the request was dropped without
   a reply.  A part is now marked ready to be continued when it is
   built (ICF_TEXT_CONT_READY), a claim is recorded with
   ICF_TEXT_CONT_CLAIMED, and a claimed command is not moved to
   ISTATE_SENT_STATUS after the send.  With a test-only msleep(200)
   between the send and that update, v1 rejected a well-behaved
   initiator's request over TCP and v2 completed the exchange.

 - isert set ISTATE_SENT_STATUS, without istate_lock, before the part
   had been unmapped, so the next part could be built and mapped over
   it, and patch 3 could free the mapped buffer.  isert now builds the
   next part, and frees a command on ISTATE_REMOVE, only after the
   completion of the previous part has unmapped it, and handles that
   completion as a Text Response even if a claim changed i_state.

 - Patch 1 also requires F=1 and C=0, so that iscsit_setup_text_cmd()
   cannot turn the live command into a Reject.

Tested on mainline a881f0a88e12, arm64 under QEMU, with KASAN and with
a non-debug configuration with SLAB_FREELIST_HARDENED, LIST_HARDENED
and INIT_ON_ALLOC_DEFAULT_ON:

 - The reproducers for patches 1 and 2 trigger without the series and
   no longer do with it.
 - Over TCP, SendTargets=All and SendTargets=<name> complete in one
   part and in several (12 targets, one of them with 24 portals,
   MaxRecvDataSegmentLength=512), also with the msleep() above.
 - iSER over soft-RoCE (rdma_rxe, open-iscsi in the same guest, KASAN):
   33 of 35 discoveries returned all 57 records in five parts.  In the
   other two the initiator timed out although the target had sent the
   parts it asked for and their sends had completed; v1 showed the
   same.
 - W=1 builds of drivers/target/iscsi/ (cxgbit included) and
   drivers/infiniband/ulp/isert/ add no warnings.  cxgbit is
   compile-tested only.

Not addressed: when a target has several portals, the later parts of a
split reply repeat entries that an earlier part already carried, as far
as I can tell because iscsit_build_sendtargets_response() subtracts the
TargetName line from skip_bytes once per portal.

The reproducer for patch 1 went to the maintainers separately.

I used an AI assistant (Claude) to find and analyze these problems, to
write the patches and to run the tests above.

v1: https://lore.kernel.org/r/20261209005237.41766-1-tomas@solveintelligence.com

Tomás Perestrelo (3):
  scsi: target: iscsi: only continue a Text command that is waiting for
    it
  scsi: target: iscsi: keep the SendTargets key across Text
    continuations
  scsi: target: iscsi: free the previous part of a SendTargets response

 drivers/infiniband/ulp/isert/ib_isert.c     | 65 ++++++++++++++++++---
 drivers/infiniband/ulp/isert/ib_isert.h     |  2 +
 drivers/target/iscsi/cxgbit/cxgbit_target.c |  2 +-
 drivers/target/iscsi/iscsi_target.c         | 43 ++++++++++----
 drivers/target/iscsi/iscsi_target_util.c    | 49 ++++++++++++++++
 include/target/iscsi/iscsi_target_core.h    |  4 ++
 6 files changed, 147 insertions(+), 18 deletions(-)

-- 
2.47.3

