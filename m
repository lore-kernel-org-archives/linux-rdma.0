Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856491;
	b=282fG8/yrjhlx6hoLMEL4g629KEi7YiSxW4xm+9pEJEROoMcc9NiRknDRnaDFVeSADh3
	 9YPlWaxdfWAz2V0ebtVLQE61WagJQH300MxJjA9DyxEMNHy5xHM2jSx0FYhTGvk4UC+Xt
	 vBU2rpT6kGC4/Uvufsl9rFsle5j8AtO8QfXt4bhOSdJ+9GexNxINasbDy0uL80gO0zmzX
	 pZXwd56ZBUmvqwit8YiA1sp33nWjZ92rudqKw6EQTVE0eL7/6dbreHcJV/CmNpquT5EEn
	 Jtzdcz6szO5De8hJ2mxFShl+XkF9h0hs4MgAAgLcE1ymGzPrrCixYUfUYAmu4Ag97yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856491;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9lR/ssyGKxsylYy68N7XrHhfHeKsirL/TQxURoOEvfQ=;
	b=UAje8fppLH3l2/nD25FvuA3G/VOe0GkzYZc5bH08PkQ6hL6ObUwy3gX9nOs5WSB4tinO
	 0mp3wwkDRa9k4pBBR7cBFZhRkLO715/3Jte1ymiQafOzGkfQuP/ozNmeXec5EGoBiQ1CV
	 JpcJYXGGxDTg4jC3Zibs1NBZen5l3KorFb9129/eOrspqnSlx2a7gj9zaT4i+hmzH2sDY
	 4bVktEAPy85TgYDHvcTo3XIG1/tUbLq4wLiqWQJpX7pyUV33OnspI9B0i/lDqapN7GjOa
	 OWOpGgJzbBwaPWvtWEYujba3GSqMop7m73yOWBU/vUYxvqaYkgS1c3A0RtP0sCS5c8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+5zPAx1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98F1606A697;
	Wed,  9 Dec 2026 22:48:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+5zPAx1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E3F1F00A11;
	Wed,  9 Dec 2026 22:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856491;
	bh=9lR/ssyGKxsylYy68N7XrHhfHeKsirL/TQxURoOEvfQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a+5zPAx1bPSlAy8pi4a2ZyH7iZBloK3MqYWW5F46GJqM/5vfMl+niFLvZECwGoscv
	 3kYIYbWW9F4uNJQ3pe9Amf4jAjL2x/eiXS34mq/xu/ix1Kxf15Tkoy+I3YwgYLbPW1
	 /FWp1dxJDR6L9+H2oeJS63y56fFOrjEhbHs1nCb49ji4LYuMo2MaEw7Q+bDC7OhRe3
	 rBmVGIoYebj1cAg/G9xBeffE1ddQDmdOcdeHbwc3Lr3ECY+O/wdp6dMSMj2m22hi44
	 7fLNnPyEYOWkwJCV8Gkl6QRQGWU69JD78mpsqqRRF5vrkTD961orVEq/HwoQwZAEC2
	 QyU8hwkc4RIRA==
From: Christian Brauner <brauner@kernel.org>
Date: Wed, 09 Dec 2026 23:47:31 +0100
Subject: [PATCH 4/6] vsock/virtio: don't linger when no task waits for the
 close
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
Message-Id: <20261209-work-net-linger-v1-4-d45eef1440b2@kernel.org>
References: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
In-Reply-To: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
To: Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 Kuniyuki Iwashima <kuniyu@google.com>, 
 "David S. Miller" <davem@davemloft.net>, Al Viro <viro@zeniv.linux.org.uk>, 
 netdev@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
 linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
 virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 "Christian Brauner (Amutable)" <brauner@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1759; i=brauner@kernel.org;
 h=from:subject:message-id; bh=N67cGW4fWB6tk9K8zycsQFdv7CpW9Yf2JLrbH7gCbKI=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGdqRv4dVENz5j33Aeek5VNKh0sE2PoRpLpR8o
 NaRUeg4xzmJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnakQAKCRCOsFbVPuyx
 LdO7D/90F1Yc+2RhEUCT/WvewUE3yWajo/8ovfrlvGeY2z876CJ0LfyryN0i3Dd3fs8Xmn8SxcC
 e2lRfek9Uzz4T39piAM4KhOyWguG2/fhIynpjr5v1q7dZxlogPWp0IohwRsx66CR6AxOIzcPdIq
 2wIqrVA2yI49nFCcBd6/Q2VxKTGd1kxLVvFtBzth50OP2Qjq+3giUAGpfK0W05zRVQPQda3vMCJ
 +ZJIHki/oq3uVLuLmud4noaGRzqdAGzJD1nbKiBDwVYk20sIjHMNig0DOEON57SekVcA5WbR8nM
 8SG7G5oCM4qBzOpWn/Sp/lqbaduCAs2Hk3qY39KgVZ/9LP3gmfuRdL6Yfdi/+PdRzp9vi0F6cf8
 v/ZDhxbbVYWMOUlRg4gBtsSeuBFN9gIVuqNbUZO52gJP1XhNjicpiJV0nmFEl5Dr8SR0wObz6r5
 ral6w2znPLiVOBpR0RSMm6OMzsl2oTRFs9xJ2sGHKeiDCbvj5sbNigbJWDV9bSbK2p3IgtyJ8z2
 8/Ef7CaaS6D2BX+uAZBodfbvfS5w8cZdCMPLzoGFZlkVHd5LgTOxJD99DXJmu/+ZaPHeDuwHYsq
 Ivm05tnTnqnaEigrhJBbBzp/ShXycxq/UJnt5p6yFOLG0ym7hk9Iko4Ei9QAE12UbFiPtlFyevr
 PszUtyY6yhAA/gw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

virtio_transport_close() lingers until the unsent bytes are gone unless
the task is exiting. The last reference to a socket can also be dropped
by a kernel thread, e.g., by the delayed_fput() work. Nobody waits for
that close either and no signal ends the wait there. The delayed_fput()
work can't release any other file meanwhile.

Use sock_close_has_waiter() so that a kernel thread doesn't linger
either.

Found by looking for other users of the test that inet_release() had.
Triggered on an unmodified kernel over the loopback transport. The
receiver sleeps in recvmsg() with its socket locked, on a page that
userfaultfd holds back. So the sender's bytes stay unsent. The sender is
left in a cycle of SCM_RIGHTS references for the AF_UNIX garbage
collector to purge and the delayed_fput() work lingers until the page is
let through. With this patch it doesn't. close() from a task lingers as
before and vsock_test passes.

Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
 net/vmw_vsock/virtio_transport_common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a480df4..08aa3fdc16cc 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1437,7 +1437,7 @@ static bool virtio_transport_close(struct vsock_sock *vsk)
 	if ((sk->sk_shutdown & SHUTDOWN_MASK) != SHUTDOWN_MASK)
 		(void)virtio_transport_shutdown(vsk, SHUTDOWN_MASK);
 
-	if (!(current->flags & PF_EXITING))
+	if (sock_close_has_waiter())
 		vsock_linger(sk);
 
 	if (sock_flag(sk, SOCK_DONE)) {

-- 
2.53.0

