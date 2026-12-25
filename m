Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798220101;
	b=ySpfPCYxG9izU2uZxDmn3ckZ5Z4ioSihAgoPwXCmA8UBrzWioLJ4Vwhv/rttfRNjiiH6
	 MqcTOiBLMQ9ieTJqZk0S6W1Mr9x78YfdhAY8xY0RjYB/wvzRa4mbbsTVW9eIlGHh0m5M1
	 iR9oUdiJSgS92hE2z4jj4cohfG57IalzIlutIwjNJIlJPzNVHweFassSPxpqrZxTdu4ng
	 TOvqIr8MgVYCegArgyL+H5C2xyLy6hdWlzZBeAbczODSClCFpk3Qi1apmK6PAyUlGGlsU
	 ygTXOOP2FSFnzUiyGJhSnpR5ieGdEcbqIZpEvB7D15nm7fox3wzRT8zILxgNtnLgafQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220101;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Mp+czTx8vlYVF5LWOzDQ4kCX7QlbqIIUCBoVI0O2LmA=;
	b=NeQocYZzfYOAlwq/FRiL64noFu3bL5bZUjKRan5rET2B8C6ImsHGvVgq21VM3ve1QUwo
	 Ew7i9YaVQjV0MXWflUJ5+2Am1W/D4YS1fiHdt7V23NnDmfh/SctUlkI3iX1+wTMsPBRcB
	 /krFF6vJRJ9wOWkOO4zbIOmK9qXs4+8xOaQwCBH+aYXEd7LgTqPQeEAYR0NRMH0EYtTIk
	 NxoOBwCSPZhK6oOSrvWwOUPAdILf3736ePv8mzY/6Aoghnem/3NJvH7y+PKNfaWatxW1k
	 pYYSI7qYx6PZWrKyIsORWfWOYBhnOu1w7YJcHj3uZ6sF9daqdlze3Vl1wBItrBFkq1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rg+v9DoG;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3433606A31A;
	Fri, 25 Dec 2026 17:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rg+v9DoG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798220100;
	b=Yekh9e+ssJ25uTn1axtoLTfMlUK+xxUFLJ8il2wyjyjh75Owms/EHTmtlgg4Uoa4m31C
	 fLCh4wzs1ccEdEb7wnG3CgwS46G/+uBkYjTGsGgAcjFc8+XJUYarxvUoFo/U/uxjHnxOb
	 U0z7uq5SGUtE0BGsDUQVwLzBbRvrq9Dt8frpQZT6LC2UVzV/ryKThf1LGwYcBSr/RQePl
	 Gh3NDhtYFytBqFmXnGcREg8oAv0Nht5ipAY2wfv9XMlx8yCnlobqg6Xqh3fwT/DKFZmhs
	 NoQJJ+505+Sn291gF0lXwU4N+cKN/mZx5nM0SSWUFHRCTTlWz3cOrIGsLcTAEKUgjZQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220100;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Mp+czTx8vlYVF5LWOzDQ4kCX7QlbqIIUCBoVI0O2LmA=;
	b=3DgOLaP4Dhk+yDANXx05doB2HC9Is0LxuYhbDfGoz9WfunL0p9Vkl15Dh1lgFrWZmDA0
	 sU10tbZBLncjZVtoED89BkVsLaE+kHtz4qDjjIQIDLWrNf1SoHEK/L8UyKn9d4+DVw/+x
	 xaWcNoPgxUMnmbIFt/WZMtweKIeiHhWz5Sx2RFgAxFVAdfkx5jXWjqdrOpMFVP4ONUQTH
	 CnNbq1VjRp+noXU1wfxQhbUIj4fY7lITjFPhVpb1tywYUA9ZVBUcKjBFBKEMLu3i5tix1
	 ipCsZ7UxBchIa4XHt6A3XOeaZOIopMSrreGOyb15mYVXl0IcA1pgQBw5SIg+vqlD5CQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C0F191F000DC;
	Fri, 25 Dec 2026 17:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798220100;
	bh=Mp+czTx8vlYVF5LWOzDQ4kCX7QlbqIIUCBoVI0O2LmA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Rg+v9DoG9F637ur8GCSf/sS9f32rzi6yzdR49YX7LHhPu+1zwXRyxpO0BHrebwtrI
	 BukmC/c69CO/KUG3sWNCPPGWxug3E/nxKgHsQe3j52Fx+j5U6hNRevKnK5XknglXaR
	 aG0xSwP41hSUL3SnUv5/qY2v818AmoxDy8H9BVjo1W92wUSCf9F1/HPIGEGvGxjjr+
	 AxRBB1tIFSONkYBU1UIDrGZYwzy4JfpXkAfswuV5LA0l+ayKFOLvENn0fjExmXqRyq
	 spfa8CTFFQLPdFtb4tZPOktHoM5BJgBNIWd8lIcYmqx61WA/oNXdz8PkOeYEGBX0Ry
	 EfJjDu86rmMIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1D7BD57A03;
	Fri, 25 Dec 2026 17:34:59 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH rdma-next v2 0/4] RDMA/siw: complete each READ exactly once
 on error and close
Date: Fri, 25 Dec 2026 17:34:55 +0000
Message-Id: <20261225-siw-reject-hdr-v2-0-f1aee2357498@jamessawyer.co.uk>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNzQ6CMBCEX4Xs2SW0AYKefA/DYdsuUoxguvyG8
 O4Cnj1OZr75VhAOngVu0QqBRy++a/egLxHYmtono3d7Bp3oXGmdovgJAzdse6xdQJVqUximjJS
 FHfoErvx8Hj4guDdhy3MP5a+SwRzkcXiMay99F5ZTPqoT+ecZFSZ4LVyVFcZRTtW9oTeL0LRwi
 G0XDy8ot237Au32v6jRAAAA
X-Change-ID: 20261224-siw-reject-hdr-142b8bea5a1c
To: Bernard Metzler <bernard.metzler@linux.dev>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798220098; l=2645;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=gV7C4mSNSmf7MZ9SHdecf8WwQLQ1dgAQjmYMRDFktew=;
 b=rMZT3t4X4Rc21+UQWoVG9DUteywtE6BM8gdVgqwiflHEGJPNjiVXibFYhjBm9dgnkfvWHs69k
 8+dkQuXFVQoAhGq3Be5wwSTl+YlZOKw5OQ1EPBl1ITf1pNBS8OPjpnK
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

After an error, siw can complete one RDMA READ twice, or leave a READ without
a completion. With nvmet-rdma the first corrupts memory and the second leaves
a release worker waiting forever in nvmet_sq_destroy(). A peer can cause both
before it is accepted as a host.

Patches 1 and 2 stop the second completion. A peer gets it by sending a
header that siw_get_hdr() rejects while another message is unfinished.
Patches 3 and 4 complete the READs that are left behind when an earlier READ
fails or the connection is closed. Patch 3 needs patch 1.

Tested on a 7.4 kernel with KASAN, using a raw iWARP peer and nvmet-rdma on
siw. Without the series, both double completions give a use-after-free and a
double free. With it there are no reports, and 10 of 10 complete READs still
work. When the peer fails one READ while a second one is outstanding, this
many connections left a stuck worker:

  mainline 82b2a2eebc     3 of 3
  Ubuntu 7.0.0-56         5 of 5 (no KASAN)
  patches 1-3             4 of 18
  all patches             0 of 19

The double completion was also reproduced between two machines on an Ubuntu
7.0 kernel. There the peer needs a read depth of 1 and two commands, because
siw_sq_flush() was only called with a pending transmit before commit
eac80b6c55ca ("RDMA/siw: Flush the ORQ when CLOSING or TERMINATE moves to
ERROR").

The reproducer is not posted here. I can send it privately to a maintainer.

---
Changes in v2:
- Merge the series "RDMA/siw: flush all outstanding READs on error and
  close" as patches 3 and 4. I had called the two series independent; that
  was wrong, patch 3 needs patch 1 (Sashiko).
- Patches 3 and 4: update the changelogs for the new order. No code changes.
- Retest the combined series.
- v1 of patches 3 and 4: https://patch.msgid.link/20261224-siw-flush-reads-v1-0-b850c41c4194@jamessawyer.co.uk
- Link to v1: https://patch.msgid.link/20261224-siw-reject-hdr-v1-0-98df58bda6af@jamessawyer.co.uk

---
James Sawyer (4):
      RDMA/siw: Complete the interrupted message, not the rejected header
      RDMA/siw: Check mpa_len before switching the receive context
      RDMA/siw: Advance the ORQ when a READ completes in error
      RDMA/siw: Flush outstanding work when closing the connection

 drivers/infiniband/sw/siw/siw_qp.c    |  4 +++-
 drivers/infiniband/sw/siw/siw_qp_rx.c | 44 +++++++++++++++++++++--------------
 2 files changed, 29 insertions(+), 19 deletions(-)
---
base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
change-id: 20261224-siw-reject-hdr-142b8bea5a1c

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


