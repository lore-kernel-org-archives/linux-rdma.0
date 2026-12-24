Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798116637;
	b=UUAiL8dcp5vqsj4g6jjFFWv1IY3/4bi1hoIHjzhYca+yT3IGfC2SfdVbDfBUh+/q3wid
	 A/YfPaxGZQsT4B0blLJv+a0JsdKv47wo6PNXOGhKiBYRxgeSS4I51b2XkHO7C0SyeYp+k
	 f2hAQAkcEpizOJTHlJBefqsVbKbUlSQFoi2w9uDKdBszWSTcPPUFiK4Nm31kyiE81pf1s
	 waX6W34K9A1aoKx3uKP+2gut6/qOigxr8bbEDdC1LOHIWB1qpaGVe2t1bICar9Kqlwlf9
	 RUWUO/THeA+VmFScEM477APJYuNv0ec+BSVwlA+4wDFyNnCnY4VWe4oHlEe4Een4rbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116637;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=nxcVqmSYtw9HhTIYPb66zSip0IBXIZSaSdO5YIE9EZQ=;
	b=B/zrg0TOBLEyy6JwEPtMuG9GPeG8pvX/MZudfggnhI/b46HL0+1fG9/lO63S8QBqt3nY
	 zP4ZVoSK+spBe/kzy07Q7pJH3pRUaxAmV/sgRdQrvVCR+i7NJs+6T0yaDuttCte8CU85d
	 z3OYwnAWsO1c3xknMfK5f6vLAAo3lO9OE1UrXjdao6sg4mlU/FY4iLdLrC5LuE+QP1fSE
	 7UqR46wc41BIzpVTpn6arM7dPYy/aydVsDT/RSGR9Qrp0kkSQTHSu6e9QCpIfU1Id3mbH
	 QOR7sInd7DmBVgEpGpqIOuVUPeEqT8Gg2TXXLYhvlaOxtCW+HdHHplFSHjRtHKPN/oQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHUP6NdO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981C1606A327;
	Thu, 24 Dec 2026 12:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHUP6NdO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798116637;
	b=VBng9r0MCfjR+D+4Kt3YkJCC28yGT8YaUnb98fn57qt2R5nK2PP1j1E1AERC2G1dDVLH
	 oNGz4iOp9R83xuSt9zoDT4GaiD9+re6vNZp078rECvrYqT5c/0uzseRu4G9xQ2nAT2zoc
	 IPqIrFiVFyREgnkZq0Onnp5iAL187KTv3yOqftF5QwBGAsF4QOgTPuYMbczu+2srZ9+JE
	 ksxdU/JwQupCdAIx7W72nxhrPQu+7WHAW4PGz9chezeFnHg2KVM8Iq8KaG4PK/asOU7xJ
	 jOJX1MOMo8PRCdf0ddP7/SYmX+D4pm1XAeT8bL7puFYXP0dPsaUhYDBP8Jcuv9R1YZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798116637;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=nxcVqmSYtw9HhTIYPb66zSip0IBXIZSaSdO5YIE9EZQ=;
	b=JdsUnsfvLi+5TAdmuEehSLSNmrLJJquL1IjlFkouUanAZMmlFZf1PwfQHn6gx30cxAK1
	 WSKejZciY66uljzsE3sVJ69RQ3nC87ytPpEG3u+n7UavFqDCvC0cKwPaYxyW0PVM/Pug+
	 7uXLBkeA1sdqiYtk5PH+WtcSDGAUz0COnNV5XMwDt+vDWPN0kbY8AWOnw2osfLr/sEZfK
	 yiCZM2CtkKUbBnAR4vhb5CI075MXhyR7CNJltAZk1oJfPrxMI/2iE8bfDLRxLbH+LDoUS
	 FExYB/Ukl+Kp97n2TVWblG91Tbx4C0n1NTwR8b9Erg6Sck2yMYxxtJtlBGilWI8pKKg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E8DD81F000DB;
	Thu, 24 Dec 2026 12:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116637;
	bh=nxcVqmSYtw9HhTIYPb66zSip0IBXIZSaSdO5YIE9EZQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MHUP6NdOg7lQGeh6qZ1Zx0/OdMWL9vlYD9dpwLCprCQtmohflkz63AI2Pb/U1nL9p
	 XzG9EP2zDv5fnPcPOeNu5Yewmf2ZAvdMM1zbkwzD19iCumTK4252+bd/y14O2GzW+I
	 7VRiS6IKVp277M9yqHqIsmE9mgH6D3wjN7nuAcnTk0ao/aVRjKa6ESnrFLUJHR6hfF
	 hBZ050L9enBJ1Bz0cqcHUo0cLu942sCvMSLLPtN2ETj0wCChBsTQjZMCixHmkQAlj6
	 YMJT8heSrHkNRnQgWBRv+0snxtWi22Z3/PzgqBpetd4sXI5IjTKIRXBqnpAm2GMbUb
	 N0k8oUPlLjdvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4003357539;
	Thu, 24 Dec 2026 12:50:36 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH rdma-next 0/2] RDMA/siw: do not complete a READ twice after
 a rejected header
Date: Thu, 24 Dec 2026 12:50:30 +0000
Message-Id: <20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMzQrCQAwGX6XkbMANVcRXEQ/782kjuEpStVD67
 m71OAwzMzlM4XTsZjK81fVRG4RNR3mI9QrW0phkK/sg0rPrhw035JGHYhx6SYeEuIshU4uehot
 Ov+GJrNwjV0wjnf/KX2kt1yEtyxfay+AjfQAAAA==
X-Change-ID: 20261224-siw-reject-hdr-142b8bea5a1c
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798116635; l=1354;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=naZjRQLfbK/j/vdV6H2a1eP7hHlyEzY0An71dWp/cTk=;
 b=zHVCj73eKYXx0F6Dz49059HXZVkSfDhhAp+ldeGdd7N5GaDd9uCAlqCz8cj89mypk3kP1rjm0
 0h6TxMMCUWyCwa5JQTINXunR7vnaAEKBjJkZxRrgv+Qq8i6/u/iZVyF
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

A peer can make siw complete one RDMA READ twice by sending a header that
siw_get_hdr() rejects while another message is unfinished. With nvmet-rdma
this corrupts memory, and the peer does not need to be an allowed host.
There are two ways to get there, one per patch.

Tested on mainline commit 82b2a2eebc with KASAN, using a raw iWARP peer and
nvmet-rdma on siw. Both cases gave a use-after-free and a double free before
the series and no reports after it. Complete READs still work.

The first case was also reproduced between two machines on an Ubuntu 7.0
kernel. There the peer needs a read depth of 1 and two commands, because
siw_sq_flush() was only called with a pending transmit before commit
eac80b6c55ca ("RDMA/siw: Flush the ORQ when CLOSING or TERMINATE moves to
ERROR").

The reproducer is not posted here. I can send it privately to a maintainer.

---
James Sawyer (2):
      RDMA/siw: Complete the interrupted message, not the rejected header
      RDMA/siw: Check mpa_len before switching the receive context

 drivers/infiniband/sw/siw/siw_qp_rx.c | 36 ++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)
---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261224-siw-reject-hdr-142b8bea5a1c

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


