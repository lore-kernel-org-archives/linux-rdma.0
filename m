Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228212;
	b=lo87q5cfYR+OQDM9ETrQLK8kMB63S82pe+Lh/T0RCY1OHCmJpoyl5IAA9SJ+XtKciBn6
	 /32eJKFCcHwpAl59T2kaejaqgvHIk1ViQ5ulg17pOrASNavpCpJ8mEngr//e3NDZsCi6W
	 I2c1fUzb4rvREF9uIq3YM9nVtyaN73qYP29tDD6gdQxTEmFHzS26U+xiKXK5UX1KDkR0+
	 Kbi0Z48bzriOmJQ69xDYjKBLhT7BLk/+3qasJhxGTM0+SWWKWe0/9t0aPX0m8hg6vBpY3
	 N0ODqkpy8+kbPrjdtUOGT/VS1aZ+DCBMtgLaTZwYlto3xUbRQkS4GyAJaJW2TczY2aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mY9lo6cinWtSH2axMdQaozj/P+DsabhYAhU4mQX0bH4=;
	b=4rdwbHirQVL+c30VtlkRt7iKoPcXyCuzU6aw+PV3b9PHGbcd9yYAcdsCwD9h2F0v575J
	 pqu/TbJLrQnG6Dlk7Yi+spZaXNNgaPq6pyctJH9uR9e7E/VMsLfNtlcel79KETZKuhxa0
	 eHxyURKAPVPS6pVbbhcPz7XhzuIkqH4P4c85pVdO5sYXXl4bfQERBoXtviFTlZiyM/DlA
	 JwurPZ/nHwwgnkSFX98R/BNUoV1Sl0UMQRAssmN5Q8c5jTsPDQHo4nNSrbxlwCpo2dsEN
	 5sBmHBPL2z9PVXz1C8nfchsZ5Ew0PAgLIatpSc9CfOZX7TuI7/yNUIWM0TIpsm9tpZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I18pypd2;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB30606A323
	for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 19:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB30606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I18pypd2
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-33fb4680717so5146765eec.1
        for <linux-rdma@vger.kernel.org>; Fri, 25 Dec 2026 11:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228211; x=1798833011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mY9lo6cinWtSH2axMdQaozj/P+DsabhYAhU4mQX0bH4=;
        b=I18pypd2/7TesL6wNq1z209H86+sG2POZa5KvfPZ75BFe533fExoDC4oT4X39KLCPk
         OSqePNtG89mJOj48DFvEvvG54LFlRB8mocpKwh2gcpbm+OhRrPdPYrLWAqiLzm9m9tRh
         VYDYUClCZbcFinUeDYfRtBmZXGD8LRKglbFrI45g7mMjrE/uWIkr9f6Tz5d8yxorLJG0
         E5tGxMBPGX8B5a64+hmt6GtEagDh1T4VosAwxjZC5S4VwOElxv6406XsfLe0IRPrV2Ke
         yJ63hj3MRhfCEfy28k23zENfW/qubH8Ts6iKkjanKqxUinY/vdyW4NtBkmLCa1qpaDtd
         CGTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228211; x=1798833011;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mY9lo6cinWtSH2axMdQaozj/P+DsabhYAhU4mQX0bH4=;
        b=s+gkXTwUkO0koYp9WdpGvTBp3z0rTL3oskidbHBX2emJZclsYKtBygsOhjDy+M/rvv
         +XxDjhg2UB6xa5JH1CgYGvl7wfOH62MLpVQpBYth5Wo8LUDwfZNxamPflq4Vy9l3A0PD
         F3g+ar9NeB423vsdni4TxSO+ERYh4wZ6zoJRozIXq1HkkItJYBpUh4a7hPLJhBCdc5CV
         YV9sf+dzW+IQwxc0vv33FKhcGRXKwptf8tKCvSe7OrdBda0QoRpPKvbxu+mYE8QlahGi
         0m+WLZKQefErWwlitm3sF8Chdt2b+KvzV91U1xW4+8jC+Vgw6Zooy1hD6l8eTWEGHDMt
         qFHA==
X-Forwarded-Encrypted: i=1; AL+hErGT1PzuRi8P0Kn40VqLMrZbsaG1ZbD40v8VqlDQLSMacJDczkUP3p1+69i6K8dKJxSpefM2ahyTXW2J@vger.kernel.org
X-Gm-Message-State: AB4q+uFl/MxSWuUk/4R1RMb65+wkFQmkO7ZMt2FVoRWmCmeo03Ey8wb8
	grkfIuF/dVNCX4NXJra5QJS9+651MR5i7QhWAw2Gh5NbxS2gL68TPXID
X-Gm-Gg: AZFdTZepHdkvM6x6cdVq8jpvq6zknWZkt5tVYP74V1R0fhSFFw6Dv5ncBZeFWz6NA98
	UtvceIIpQDKEMZb+TRZBI4zljaFpjw+l6JNVE7jvRnJqdmDyZz+B52EamgbdNJL6Vzy9Su6ui7G
	5y8qJnjqyVi+/x8PvFPN0KkN8bg/g+mgENFxdYoLKX1gUdNmjFF1c0dRg72RrgUGeslIhfDP/dd
	QWN0/QJCafRKA1ilD+9LLbgtQas+OYrWf9P48LA+sMd9uqMadOB0X/KopDGCBLrcHBLfXUYHo5S
	hAg0cGuu9hmMgFYKc4pUhSikjiB0fJx8TtYfQAt/fTlvUWAKJm0w7LtE+rIO6OIndVtjWzHiLh2
	qwZ4dbuPHXbEa9fo7eA9JYD3g0RbOnX61m+kjFCq5j7Ng4qswW+ctb5p5WOxt3/F5oG53dc7jZ3
	JUjNTRMHW/S5ePfAURL8FMtFYjat0YWrvTFm5Sli/QCwFkC4ErCRTA6qllzAAjaYFeHh10TuiNE
	FXl63sjdighLMJQ78JVwmmrU6fUK6BCLTSEpsWx76n0souJUFuiYqq69FpyxuJ/8dvddM09KlMv
	cQh8GXBR+W6WB3QoorVbyzcSWZAhA7IuULOoPicEoQGIWglwX23RejyNnvcEdjWaDsk4efaJwBj
	pZoZpi5pC7UcmKalP0MzC6+nQzn/meEoQAIwlEbrj0HUJZ4u//2D+9mrrdpfHn6IY1/jm3mPJbs
	E7N4kMY8GRO36kBQZiNgQ2I2w=
X-Received: by 2002:a05:7300:8196:b0:386:9a67:3be with SMTP id 5a478bee46e88-38b27a88b26mr17883282eec.23.1798228210541;
        Fri, 25 Dec 2026 11:50:10 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm24729877eec.8.2026.12.25.11.50.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 11:50:10 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: Bob Pearson <rpearsonhpe@gmail.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Vangelis Tasoulas <vangelis@tasoulas.net>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: [PATCH rdma-next RESEND 0/3] RDMA/rxe: Fix a read that reports success without its data
Date: Fri, 25 Dec 2026 11:50:05 -0800
Message-Id: <20261225195008.54115-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Yifan Feng <yifan.feng@bytedance.com>

A soft RoCE RDMA READ can complete with IB_WC_SUCCESS and byte_len set to
the whole transfer length while none of the data arrived.

The responder is the first half.  read_reply() leaves rdatm_res_state_new
before it sends the first packet of a read response, so when that send
fails the resource keeps the state of a response that is under way while
res->read.resid and res->cur_psn still describe the packet that was never
sent.  The next read request at that PSN is answered with a RDMA READ
RESPONSE MIDDLE packet carrying the PSN of the first packet.  Patch 1
chooses the opcode from the data that was sent instead.  It also keeps
the memory-region pointer NULL when resending the response of a zero-byte
read, which has no valid memory key to recheck; without that the same
failed send ends the read with a remote access error.

The requester is the second half.  check_ack() returns COMPST_ERROR for a
response packet that cannot start a response sequence without setting
wqe->status, so do_complete() reports the IB_WC_SUCCESS the work request
still carries and make_send_cqe() fills in the full byte_len.  Patch 2
returns COMPST_ERROR_RETRY there, so the requester can retry instead of
completing the read with the unchanged success status.

Six more paths of check_ack() return COMPST_ERROR with wqe->status
untouched, so a peer that answers a read or an atomic with a NAK
syndrome, a reserved AETH type or an unexpected opcode ends the work
request the same way.  Patch 3 sets IB_WC_FATAL_ERR on all of them, as
the one path of that function which already does.

Reproduced with rxe on a veth pair between two network namespaces, with an
nftables rule in the output hook of the server that drops the first packet
of every read response: a 64 KiB read completes with success and 0 of
65536 bytes.  With patches 1 and 2 it returns an RNR retry error after a
finite retry limit, or delivers all 65536 bytes once the rule is removed.
A zero-byte read also succeeds after the drop stops.  With 5% of the
read response packets dropped, rping finished 2 of 5 runs before and
5 of 5 after.  The paths of patch 3 were reached with a responder changed
for the test to answer a read with AETH_NAK_REM_ACC_ERR and a send with a
reserved AETH type: without the patch the read completes with success and
byte_len 65536 and rxe_comp.c:899 warns, with it both complete with a
fatal error.

Tested in arm64 QEMU with two rxe devices on a veth pair, with KASAN
and lockdep on and no report.
Found and written with the help of an AI coding assistant.

This is a resend as a new thread, as Leon asked: the first posting went
out in two parts a day apart.  The patches are unchanged.  The author
address is now my work address.
https://lore.kernel.org/r/20261220234734.16951-1-evanfengff@gmail.com

Yifan Feng (3):
  RDMA/rxe: Restart a read response whose first packet was not sent
  RDMA/rxe: Do not report success for a read whose data never arrived
  RDMA/rxe: Set a completion status on the remaining check_ack() errors

 drivers/infiniband/sw/rxe/rxe_comp.c | 17 +++++++++++++----
 drivers/infiniband/sw/rxe/rxe_resp.c | 22 ++++++++++++++--------
 2 files changed, 27 insertions(+), 12 deletions(-)


base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
-- 
2.39.3 (Apple Git-146)

