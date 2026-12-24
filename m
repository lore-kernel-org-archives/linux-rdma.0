Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798119134;
	b=qn0slXMTb+kGsDh/oacM82FLU3bIqJ6qe+LNonZt1IBLxnuRW0cURxLkxi6mENalDoUM
	 BU3UVF/Jso+H2IUHcHjShf5gcbHQnRYSI0YHNjX/pR3d2wHPU/xouxLWjrlAgtuXxlnUA
	 t8kVXpW9gteW1e1O2t4NNk7gKMQw5Z/FAjt+9/8ryz2HAnzyO7SpQe5r4z0Ceu5g9xWTr
	 JZaqsGlwZhMNYhHJ9cB8vp27pO7J4NUy2acRSfTtf91NVi5IQjOsIaGPkBj7sF/NX3Nlu
	 Gl1XpUubdbWnzKsViNno1h0dnkNH5IR3OlVYN8Ep6xJFroJccK5Hm1zMpYW3u1e4/7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119134;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=u8b0LaeP6nvzIBoEx/TmTh5GFM/A3j67uU5GNzAnOto=;
	b=YNFAjb15ap6LS7AChFCAogwXcCn/F2v948p3O9f2VCx96vGcu7iJFwtCkdSMdhYSwmU2
	 yATKa4ndfF8TTKKEswrpmaw6/cUrhYdg1V9VH1zQNouBoxAjhpU73w2Ge6lzuIZjhmjjf
	 vofLTJNOaKiI93/oE7kJpH0RUe77nFc3SxxHqeW6eZHOYMpHpxQJK4b9GIsX+Hw76kCJn
	 gLQIK7ah+IpKTzF3XIoA/oIrZy4Zavk2OcSy0vf5MqJfXYXE6xo2EqiTfljHjIX64Dl+G
	 jJOW6oYu8M1NEbYHVPRQ+rtMAh/kVfhG5oqDZt4RTc2SLfQKzWAIoV3tduBugaGDLjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IY1C1KzX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16077606A31A;
	Thu, 24 Dec 2026 13:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IY1C1KzX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798119133;
	b=LHJd9F+5nF1Byq6LCfOw1jEm1u7KjJOfZuu86ARs8/o36S4z1EnHhmqAf5Jvi40UJXTk
	 Eo1KGeZ5Rijj9hkzWLAFyZCu+p6qf2uBeqbBiDZjq5T2wB6TZdMRlC6DQ8rdpsLgC1a17
	 NQq9C0h4XPjG30CXsDnKT9B7xk2rhtyAk7ioI/Hr5HTBm1QGQ8dGIpxq9WdsYFx9CNz2h
	 2UoOoLNgw0gwtKWSh+KXjQA+D4PgALaProKoZd8ZVPwz+w245/yR1JJNvFMlpmQ9+RPvb
	 XeA7DVva+MyQGZn43rIZhwk1L41/P93kzZHc6GMeVBnfW6WFzegUsMm2xF7Q1frrMpQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798119133;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=u8b0LaeP6nvzIBoEx/TmTh5GFM/A3j67uU5GNzAnOto=;
	b=WsXhwmHQoIUgquhVYB0EYRvn6RVIDqGzn+mcDQ7paaZBvAPgqCE3JQRjribqjzc9GUix
	 b1z/uWd4WGNF03MG5I8BCYcDxQiI7KYR7gwSb4lFQlX5iTRV3aFRwiOmkxkElrRRh1JUm
	 /i6mnWEtvIafgJGR9YmbTnUMZOBUHwYjwrf6I8G/xoqduHxeQr2r+pfjVa0qUU1Jb/Z60
	 Es2kD7QdpNvPzxnTC29Lt7WwNwS1V2AHiHShecMsIISCqKOr4/l2Zdh9Ww68O+RxeBYKs
	 92MqHehMr1IbeSUIDiMF7C/XHh89WRJaPA3DiGVvfAl+MxSNTlbOCP8meet6ZlgM6tg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3F4181F000D9;
	Thu, 24 Dec 2026 13:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798119133;
	bh=u8b0LaeP6nvzIBoEx/TmTh5GFM/A3j67uU5GNzAnOto=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IY1C1KzXFRXYHdXk3DoXeovqa420q/mw+BfAX+73s+RHFXtHbetzWo4OIvADas6lk
	 shO/Z7UzUeQW3lvvNC9lN+0cQAttCiNPjhQ7UDt/worINp0MJYvTvh+9tDc8tzvvCH
	 vwnf/zgYnS2l9ldbBrlCe+8Oc28uGRHpdnDHgU9I94aIEaXujXOxw+ezlSweKSK+85
	 mzSAWZ+d6lf5IDR2b+yQFViPJ86nLQt81+M7AeFO6eFdWVwh1aVUTsHGF1lzKtIF/+
	 3o4Ha7qqnQ0Ipbs5Gdzganb9B0cSgGCub38H5h7/YvxsR0E0qC+knuMBGaUsP2+I5E
	 uaYJRi2N07ZAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 92A3E5756A;
	Thu, 24 Dec 2026 13:32:12 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH rdma-next 0/2] RDMA/siw: flush all outstanding READs on
 error and close
Date: Thu, 24 Dec 2026 13:32:09 +0000
Message-Id: <20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QrCMAwAf2Xk2cBayhR/RXzo2mSLaJVk08HYv
 1vd43HcrWCkQgbnZgWlt5g8SwV3aCCNsQyEkiuDb33nvA9o8kG+zzaiUsyGoeNwbGNiPjmo1Uu
 JZfkfL6D5EbHQMsF1Vzb3N0rT7wjb9gVh7KjdfgAAAA==
X-Change-ID: 20261224-siw-flush-reads-46f470acff81
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798119132; l=1497;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=odh+fhlG0dDoy4d+hBm3QVXPGVd+KblXoUui9i9SrPM=;
 b=pE6WO/vN8y0XTnaqhppHRzkC3LETA4BuD32iJdwN72BIcHu0m0QXzEj59P5YJm8qtzL0KBg+k
 ROuIBFBe3skCQzoC/MDDudbMqPypsO60lRsbPY+HsKTztrlztG7C9/u
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

An RDMA READ that waits for its response can be left without a completion
when an earlier READ fails, or when the connection is closed. nvmet-rdma
then waits forever in nvmet_sq_destroy(). A peer can cause this before it is
accepted as a host, and one worker is lost per connection.

There are two causes, one per patch. Both patches are needed.

Tested with a raw iWARP peer and nvmet-rdma on siw. The peer fails one READ
while a second one is outstanding. All kernels except the Ubuntu one had
KASAN enabled. Connections that left a stuck worker:

  mainline 82b2a2eebc     3 of 3
  Ubuntu 7.0.0-56         5 of 5
  patch 1 only            8 of 20
  both patches            0 of 20

Complete READs still work.

I found this while testing the series below. The two series are independent
and apply in either order.

Link: https://lore.kernel.org/r/20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk

The reproducer is not posted here. I can send it privately to a maintainer.

---
James Sawyer (2):
      RDMA/siw: Advance the ORQ when a READ completes in error
      RDMA/siw: Flush outstanding work when closing the connection

 drivers/infiniband/sw/siw/siw_qp.c    | 4 +++-
 drivers/infiniband/sw/siw/siw_qp_rx.c | 8 +++++++-
 2 files changed, 10 insertions(+), 2 deletions(-)
---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261224-siw-flush-reads-46f470acff81

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


