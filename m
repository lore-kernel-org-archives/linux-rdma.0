Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856476;
	b=mkrZk+WjEQKp0XhyU6lkkMS1B/jlzAqW2MwGCYgnPW03Qf/sHZdRyyRxGWvbzVO00vlF
	 46KNLbIXxnj0ODdi2itPtgL2S6mHIoxdAPy/V4SECqoND9av76Uv0L8BidVciSvIJgoBp
	 qaQS3+3mIYpYjvA/Afji7s/hq1PZrlMHOoGt0VGzTIPzS2eK2QT5J4ZOzB2foUf9ViL4J
	 jt1QsNsRDwr3HM93tJ3vLyT/tQx9hH/VaBIDUYuHzBs3Pmq+1hQkdQeHORxd8r/iGEZzn
	 XkjBh8sxLlB2fnENRnuESjKW/8/5+BbLUcyy0iTo82WHYTx9PQgJsoMur1TM+Ec+eGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856476;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ikomuTsFbatgzoevlwTZytJwKnKp+co4ME/ML8eUd3o=;
	b=Mr1GUwaKfPYQwSRfXhPxE6e79mKuWNsNQgV4fvWUVmxk/aWfGis3ibLFti3iM6lE8eIW
	 iz1b7aJBz3rhhK081asASiu4YfkQOS8Cbx6puv9cHBsdX5ufg9hzfqpVtXMJ0EwjEYBn3
	 PhWsd9BYvZCh7P/ytSLm0jYDkjxTfK1VhV08ybVp3QBr3mR0jYfS6T/JZWVASrFerpyHG
	 TnoEf9yyHah/L8rxNaXWqBnABRS57A4S2YB3Ba63ZbvKpcmYxceAfTB1sYZeOrYX344F5
	 eKEbNki9b2tS40DHuNcfe4Vd6kpoGYmLwVq9nNm3Qop3l2zpo+86AzbeCGvf6AaqKLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgnuCQ5V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754F3606A31A;
	Wed,  9 Dec 2026 22:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgnuCQ5V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A189F1F00936;
	Wed,  9 Dec 2026 22:47:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856476;
	bh=ikomuTsFbatgzoevlwTZytJwKnKp+co4ME/ML8eUd3o=;
	h=From:Subject:Date:To:Cc;
	b=NgnuCQ5Vzs8KIK2RLPne3cPKzbNkW6lrvZfPvPCg2sjLPWzy9sRQ+xyZW6jrl0jAh
	 mNWIATh9asF6EyUqt15QbLCBPZMN81ob/irXfuZzMLSRyjTPXElLW27uVH2iThlU7r
	 Jzl6423ypR3XtOou0X4VslpWFL/c/iQVKAlQMCeoYrPy/KoIWoEOE+IblGyD7SGkmV
	 vWIWZ7sc0lvi2/1ZwgJNt0E+U8mBqXOLdwJXnvUNqirivUXvoTWMRMWaMPKctB2kL9
	 YAmqxwWvEIAvYRcaN5auxm8rXs94Qz8TiomNadY/mR+Az21RN3AK2q0/zZ/9r7ScW+
	 w+zZ5xbEiP+Jw==
From: Christian Brauner <brauner@kernel.org>
Subject: [PATCH 0/6] net: don't linger when no task waits for the close
Date: Wed, 09 Dec 2026 23:47:27 +0100
Message-Id: <20261209-work-net-linger-v1-0-d45eef1440b2@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSQ7CMAxFr1J5jaMmopXKVRCLxBhqQCmyyyBVv
 TsJXb4/vAWMVdjg0Cyg/BaTKRfwuwZojPnKKOfCENrQ+9AO+Jn0jplnfEhpFQe/J+bQU5c6KK+
 n8kW+f+PxtLG90o1prpq6SNEYk8ZMY42q0BWh24Su1rCuP54JZfaaAAAA
X-Change-ID: 20261209-work-net-linger-914cee26c5b5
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4054; i=brauner@kernel.org;
 h=from:subject:message-id; bh=TYSLbV5kaM19vuhHDsCih+TCDir4dP67WLhq6pnQm58=;
 b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrGdqLFbzVGWHom/UzSTDtxuBwyE11fSaDmP45/
 QCaFsCP92yJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCaxnaiwAKCRCOsFbVPuyx
 LX6jD/wLyQ7zHsKmScn0A8exsXORmDRf2SeczLGQ81iZX6a9FWnivFYqAN85AdTZ4yyXVPwALZP
 teVqcOKazOswWSLCMPykab0VZvJ+eZ3CqYvb0hCzPuoYFnR1qteISm9Gyeh1GPBmaATD34dF2im
 LO4Muq+8W54eRJWj64TZMRAsHaTJweqcbpOKQRNv0LiJImXpAtd0orFyLj5dWCPp2siRPr6SRwO
 H2Pz+uE5GUvhIENL0c3QPz1UgtusJxV/ukPs8sAxMhWsyUPR8wBBxJICo6H9XKM5eD6GXBeD+q6
 dcMJBnT3un507UZzLH7sUW+rNJ0HKb6+dk/Wa0P7vxIZWLLNdIewiAD8l+FwTnJxLe/xanh+akW
 WNkN0ew7EeOJ71PKBWUyDEhZCwvGlLwfANBgdxcTCo2kx3iQRfIYBDL2W1g2x0sqVoYGbt4AxS5
 wmKEBnH40zOsm7cQJvo4tBNCWoF0Jg0gXpfH6ujMciWQtK29L9yt85oqs2wGFhj5HPC/DarqK9/
 gNapTUwd8kYhXcyIjiGlfZp4vq5kG2xeJXeNUBWAOiEvCYseIJX86d/m+9GqCJ7XOyKl6lAr64j
 pZ9KvjpkrBNvBtm0vMnxllt9nt5Il7oPMOpdkXCzOHqVnRFPAgootOXczSjCdXtW597jlGsfqXL
 JbQNMKRmo8cpV0Q==
X-Developer-Key: i=brauner@kernel.org; a=openpgp;
 fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624

With SO_LINGER a close waits for the peer on behalf of the task that
closes the socket. The protocols know that nobody waits when the task
is exiting and don't linger then. But the last reference to a socket
can also be dropped by a kernel thread. And a kernel thread lingers.

The worst case is the delayed_fput() work. It releases every file that
a kernel thread or an interrupt dropped the last reference to. There's
one such work for the whole system and it releases one file after the
other. So when the AF_UNIX garbage collector purges a cycle of
SCM_RIGHTS references that contains a TCP socket with SO_LINGER whose
peer doesn't read, the work sits in sk_stream_wait_close() for the
linger time that the user picked and no signal can end that. Meanwhile
no other deferred fput on the system completes. An unprivileged user
can set this up and AIO poll gets a socket there just as well. That's a
DoS.

It isn't limited to TCP. Everything that goes through inet_release()
has it and so do Bluetooth, SMC, vsock and af_iucv.

The same stall through the kTLS close flush is being fixed in [1]. That
patch leaves SO_LINGER alone.

So add sock_close_has_waiter() and use it wherever a close lingers. A
kernel thread and an exiting task don't wait. Such a close behaves as if
SO_LINGER wasn't set. For TCP, MPTCP and SCTP the data that is queued is
still sent and a linger time of zero still aborts the connection. A task
that calls close() lingers as before and so do io_uring workers. The
last patch adds tests for all of that.

I went through the in-kernel socket users. None of them wants a close
that blocks. Where they touch SO_LINGER at all they clear it or set a
linger time of zero.

Everything but af_iucv was triggered and tested on unmodified kernels.
The patches say how.

A few notes:

- SMC waits two seconds for its send buffer to drain even without
  SO_LINGER. It skips that for an exiting task and with this series for
  a kernel thread as well. Whatever is still in the send buffer may be
  lost then. That's what an exiting task gets today.

- af_iucv lingers for an exiting task, too. With this series it doesn't
  anymore. It still waits for up to IUCV_DISCONN_TIMEOUT as it does
  without SO_LINGER. I didn't touch that default as I can't test
  af_iucv. That patch is only compile tested.

- Some protocols wait in their release for other reasons than SO_LINGER,
  e.g., L2CAP for acks in ERTM mode, TIPC for a congested connection,
  CAN isotp and j1939 for a transfer to finish. I left those alone.
  They hold up the delayed_fput() work as well but that's a different
  problem. But that also should be fixed.

[1]: https://lore.kernel.org/20261207-ktls-close-v3-v3-1-45861e42ea9f@certik.com

Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
---
Christian Brauner (6):
      net: don't linger when no task waits for the close
      Bluetooth: don't linger when no task waits for the close
      net/smc: don't wait when no task waits for the close
      vsock/virtio: don't linger when no task waits for the close
      net/iucv: don't linger when no task waits for the close
      selftests: net: test who waits for a close with SO_LINGER

 include/net/sock.h                      |  10 +
 net/bluetooth/iso.c                     |   4 +-
 net/bluetooth/l2cap_sock.c              |   2 +-
 net/bluetooth/rfcomm/sock.c             |   2 +-
 net/bluetooth/sco.c                     |   4 +-
 net/ipv4/af_inet.c                      |   7 +-
 net/iucv/af_iucv.c                      |   2 +
 net/smc/smc_close.c                     |   4 +-
 net/vmw_vsock/virtio_transport_common.c |   2 +-
 tools/testing/selftests/net/.gitignore  |   1 +
 tools/testing/selftests/net/Makefile    |   1 +
 tools/testing/selftests/net/so_linger.c | 557 ++++++++++++++++++++++++++++++++
 12 files changed, 583 insertions(+), 13 deletions(-)
---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261209-work-net-linger-914cee26c5b5

