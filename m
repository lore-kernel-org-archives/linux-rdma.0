Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777562;
	b=nIgQ5fr4WlPfOnUgQ77bjxtxkFu2VvEruuMdGBrb8rajdykNplY7gdc7g5DiBcyEf0VB
	 UYDFmvseHr2VNI5Bydag4hzOa+rj8beiOQncYoESliUlPB3oNK0UGA/UslJ+gSEXwvByB
	 meURogTs0tmpMjVYurAc8Xi/r/anp5PyHVuoUE3wrrfvHAvpG6/WWBMHTHs+1KqSSwyXR
	 E4hnrYeMS4jKllhFXooKBKhdpPY5jAdhH/ThYohMNXj5VnZb2//0bXRMSA2B5S+ERzUo4
	 KBscvOeXK9SjHljT18CTe3PMxsbZzCCJP7m7WLW0JTBHmkm8khBxOEButZnOz9T958w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=j6OG5bIFp9poNYXEbEsClypeJt+kTQGZrfCgcDz5hmY=;
	b=PmFE1G7+eemxTBGrBogdh1lzw2hhFSIhTKzQvpm4zQH8v6DzHMzfimFXyhPutewpcdBj
	 Hnydg6VertBxmilX4YG+8H2T88PuuiY01AqzM0Uv9GDG7/RzYtR3LT1QCdqfjc34iiWPw
	 vOXR1WL0Rrun3nXB1AhFanLCiKlAr0gwvFIhP1k5g2mdtZRK3bR9MvisnwBh3Qzn2V5x7
	 uubHKZtZ535qT3SeHQjEg00nTZWyMUiSMPoBr6s6qDs9I0mTA1UmLFyz132YiBd+jO0Hl
	 EQWUrhRrNkbwZ+s2a4QsNT2locJvoJ+2RODLT5m5zWbEeDEsF/4qOhL5G6DCa8C+pDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=solveintelligence.com;
	spf=pass smtp.mailfrom=solveintelligence.com;
	dkim=pass header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=LbboGtL4;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1433E606A32D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 00:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1433E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=solveintelligence.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=solveintelligence.com header.i=@solveintelligence.com header.a=rsa-sha256 header.s=google header.b=LbboGtL4
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so321023f8f.1
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 16:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=solveintelligence.com; s=google; t=1796777560; x=1797382360; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j6OG5bIFp9poNYXEbEsClypeJt+kTQGZrfCgcDz5hmY=;
        b=LbboGtL4OAN0WtUJu/IedZw8oRAC96gFbQ3FMbwY8wQGkXaCadOUmHNE3lYxuCqB+r
         cl191q1TA2EAbD5I9wnR3gEuwqH6L53JqmVTauh0lXP47NoiqkdpxlecmIJprtaV07lz
         NSHmxoWV6JCQvCD8F1M3huuLlUbqNha+4LuIuBjUumMf9rqjyjjJqvch+5HVll7UPHlz
         PI6LSmbBA7sg9Iqb8bHGgtiS72AJ1CUQG87/mvN63fEXWQ2hcg1VRUEnU3moePTkQnh7
         LlM7h1CYJFH0cuqUzNqeKJTWIUCMsH7zbrf6vEqGwSMlsBD7s8o6E80jTj8iZBL6FIFe
         MZ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796777560; x=1797382360;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=j6OG5bIFp9poNYXEbEsClypeJt+kTQGZrfCgcDz5hmY=;
        b=NU2bEj+OuUKkkTK9EqBWFeA763wQbDnDn116nrwjGlviYBqLotBav+tREojt3P8Syz
         a3KwtDG+rAzSqL0UjYsSo1xWD7er4mrt1EqDTKrRu1fxDIu8Umbj7i7Y2jM+YCTtzCXJ
         1/uPb3B4EuqpV4YpnPIzBdMbo6Fl1Zt8qxycqF0oqGyvj128I64teLqPM8RWxaSxUnvR
         gnZpK6wyRMHBnbBe0pRh8+rzYfmhiyd7/+pItKT6Zd9GvijjkZzxPFNxi+b5bpv0Tqsq
         KFUuT56a8bXwbKhKsZ27nYFeava+3hHLxpiKBIxB4/3NQ3+DjuOOAqKN5CleJwgMJ7RO
         zYbw==
X-Forwarded-Encrypted: i=1; AL+hErFUxbBDBD8TEMeR867NIUnqGKIoOUgh/9K8q1BA6cOktSlitMQ2mlWSUfw2b9d8kaKL1QyRw3eq/njZ@vger.kernel.org
X-Gm-Message-State: AB4q+uHK4fVAThi6JjkBtoE+LeJqQXVaSAY3qp9TnD4r4HkTvpF3gcBK
	/TDUBmBE2YA4u4aOtlb+2m6+msynyvp/x9qprfRpLX6zDgSXfomegTT73k+GMQTmcHs=
X-Gm-Gg: AZFdTZdQOazgkfTLZzNcBPkT4sSkWAlhathPeG1py6EgFmDEWCPj9WnumkfrwXQ3Uan
	/3cFOKICg7GLmgPK+E4GKMLO7nVVfC4WPGhCdiR8GbMFlQf57gx3vLrqYAu1+uSDJZl0oNQgAT1
	b88y+C7M/fBTL8/pFMoUM2RoO/wGKQxWSJ4Kq0yub4VIYymgFCKpdjlfYxx2vjAuHNIZyV0ARIz
	vCfUQ2la31t146Wa2mytSeOlJkbgWyCtnkBIZaV1TTOKgYTJiFAjXQ5Pgt6uiuTXIvsq+NfXgtR
	PY1NSxzNKLktngd6n9/YyTxyqbkbltX1+SDD2U2aCWeeb0eiwV0PxQ/ELQc+hN9hm8nPLxTbgDJ
	GJsPHEtffVGBQny69MB6sOoILmJz4SjJ9s/ELcHnLfIdfNrdUYAXzi4mGBwnkPMISyWRaMPgjMx
	UNltwERWyIjdel2lAEnBc53qlWn8Q2PuYSbcLLYFscky0QDOOLXIFWICuBsjTa/lHOo1XHnbPze
	QEqnQIrQ6OBaS152kcz4aSj84mIzRGXmxIa+SZGSTyzOsyg8lPeAev/V18UXBQqUkmmmsjbr/ni
	IGlJJxP2YKDMKxr5t5bovFbZyfOPK4TGiNfaOWn60DVoM5yN3f1alzCE29Qu0uJdIjWiWy1XfVr
	ys7MRdNWZ8PMSMKsUk4fb+6szaia4c6ZN5y2984wLLctLNQDZ/OP6cTzOCyWEQQVDrc5F0u66DZ
	EahOGTj/UTUlZwwpKQC2f8E74sWA==
X-Received: by 2002:a05:6000:29c9:b0:4a4:4229:c3a2 with SMTP id ffacd0b85a97d-4e0453c741emr1407214f8f.11.1796777560382;
        Tue, 08 Dec 2026 16:52:40 -0800 (PST)
Received: from localhost.localdomain ([213.86.244.133])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca70e7sm2856613f8f.2.2026.12.08.16.52.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 16:52:40 -0800 (PST)
From: =?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
To: mkp@kernel.org,
	sagi@grimberg.me,
	jgg@ziepe.ca,
	leon@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	=?UTF-8?q?Tom=C3=A1s=20Perestrelo?= <tomas@solveintelligence.com>
Subject: [PATCH 0/3] scsi: target: iscsi: fix Text continuation handling
Date: Wed,  9 Dec 2026 00:52:33 +0000
Message-ID: <20261209005237.41766-1-tomas@solveintelligence.com>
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
       it has been freed.  Checking the opcode and the Target Transfer
       Tag does not prevent that; the state of the command has to be
       checked as well.

  2/3  An initiator that follows the protocol crashes the TX thread when
       the reply to SendTargets=<name> needs more than one part, because
       the text of the request is freed when it is continued.

  3/3  Every continued part leaks the buffer of the previous one.

Patch 1 overlaps with James Sawyer's "reject Text data on a
continuation request" [1], and it tries to take into account what the
Sashiko reviews said about that patch and about two of Andrew
Stellman's [2][3][4].  The command that was looked up is never turned
into a Reject, and a request that does not qualify is handled like one
with an unknown Initiator Task Tag: a Reject from a new command, and
the connection is dropped, so no data segment is left unread.

Tested on mainline a881f0a88e12 and with the series applied to 7.3.8,
arm64 under QEMU, iSCSI over TCP, with KASAN and with a non-debug
configuration:

 - The reproducers for patches 1 and 2 trigger without the series and
   no longer do with it.
 - SendTargets=All and SendTargets=<name> complete in one part and in
   several (12 targets, one of them with 24 portals,
   MaxRecvDataSegmentLength=512), and SendTargets=All returns the same
   bytes as before the series.
 - 3000 SendTargets=All exchanges of five parts each grow kmalloc-512
   by 12012 objects without the series and by none with it.
 - About 20000 sessions sending a random mix of valid and invalid Text
   Requests (15500 of them against KASAN kernels), and 13 minutes of a
   protocol fuzzer in three guests (about 6500 tests, 60000 PDUs), left
   nothing in the kernel log with the series.  Without it the same mix
   triggers the double free of patch 1 within seconds.

isert and cxgbit are compile-tested only (W=1, no new warnings).

Not addressed: when a target has several portals, the later parts of a
split reply repeat entries that an earlier part already carried, as far
as I can tell because iscsit_build_sendtargets_response() subtracts the
TargetName line from skip_bytes once per portal.  The series does not
change that.

The reproducer for patch 1 goes to the maintainers separately.

I used an AI assistant (Claude) to find and analyze these problems, to
write the patches and to run the tests above.

[1] https://lore.kernel.org/r/20261203-iscsi-text-double-listadd-v3-1-75dd3ef9ce30@jamessawyer.co.uk
[2] https://lore.kernel.org/r/sashiko-outbox-247965@kernel.org
[3] https://lore.kernel.org/r/sashiko-outbox-246280@kernel.org
[4] https://lore.kernel.org/r/sashiko-outbox-250522@kernel.org

Tomás Perestrelo (3):
  scsi: target: iscsi: only continue a Text command that is waiting for
    it
  scsi: target: iscsi: keep the SendTargets key across Text
    continuations
  scsi: target: iscsi: free the previous part of a SendTargets response

 drivers/infiniband/ulp/isert/ib_isert.c     |  8 ++---
 drivers/target/iscsi/cxgbit/cxgbit_target.c |  2 +-
 drivers/target/iscsi/iscsi_target.c         | 24 ++++++++-----
 drivers/target/iscsi/iscsi_target_util.c    | 39 +++++++++++++++++++++
 include/target/iscsi/iscsi_target_core.h    |  2 ++
 5 files changed, 61 insertions(+), 14 deletions(-)

-- 
2.47.3

