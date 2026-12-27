Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332749;
	b=2zVrcxonniXOTG2Sm3P3KoqOcFge/6YtRkr3V4QNXE1JFKOwaPYrJhZ1VkOIZueegTBX
	 wiQIJfCtkQcRBi2ShMyLQFOUkmlA/tfTjRXIXWTcXkF8+NNMiCv/KyoEGp42rRP3ZFBPW
	 431c5idgRL/t8AwCtH/7hSCyqfMz4vWKLUcvGaVAdhJXhxE0HM7BkwxKC/mh8M1MQn5Yb
	 2I2KkosoFaarp7XCWmCEjXyucoZD9thP94g449WXRDwwqB8e4hoGG1wSjxihe2i0OiGlP
	 m6uvJnmcSt2E02D8WoYvcBsr2GXs1GSxSmFVtn8KKcIgLSR8vUenccB9ClOnoIwpuFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332749;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:User-Agent:MIME-Version:
	 Content-Transfer-Encoding;
	bh=anWetzRcb8AWuYkeEtYQU19HbkKoY9Rqkq2O8XdtzkY=;
	b=bMJ4sSmWWNdU4Ky/deU7tAOK4fSuGX32J4H16lMPRrONvW7Hh66PhrHgOoGDDRwBBQO8
	 r88kBF+7Aq4vkAub5KN8GKplPxne5FFRTOfF/PRea+ofGI63D3zXG01hhMvHUZny4yqNO
	 qpf/ZFJyEPhyDz9ynN1v0nqAvKidxcc/eEJa0T6vInZc9dyToAmNxH7rkb4MYN1SslYzR
	 jnuXKH6GBVHM3CDdYBUVykk/S2OEo7Yf31tOGv2yOqQuBumqBV2cu0gd6oixHRckLnjYA
	 PB4elKP3d/ihe3SXOO+NBvJmG5a10nAXk5yWNSMffabyf0Rrpp0hOVRy3Z7te+Jv1dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La0fGLQX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8501E606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 00:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=La0fGLQX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37A71F000DA;
	Sun, 27 Dec 2026 00:52:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332749;
	bh=anWetzRcb8AWuYkeEtYQU19HbkKoY9Rqkq2O8XdtzkY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=La0fGLQXn3L1818gDkOJ7PL9C/slzG7GpzJUhHH92JikxaDg1LnzTttZESVZxQW4V
	 dNE9Uw1Bacy+8svxa3TbdGldNk2ZS2nf/4fg2qGMMIFlTaNxFZTF2+e+XsOpwnTnsH
	 n448SnNQvX4c76vGHv15cD+l92xBsx5V+PJ3Yw24y+wcGNNIVykEBO2wwCRdW1rkA5
	 E2+CuZgWGYRMbyCYs9FLKrNXOY5Hf5X4fu2shLfMAQtsgZ4MQ5F4i9nV1p/YZ92fCE
	 EzYvX98i4fme57+27wu1oAeag9UjyyoAYEsox5vTldlj5e4TVsyDaitqBJJMMWuotN
	 d8mHr6JFwE5dw==
Message-ID: <067c1577766a3b44fde2ab114bc3048e7956a655.camel@kernel.org>
Subject: Re: [PATCH rdma-next 0/3] RDMA/rxe and siw netns placement
From: Geliang Tang <geliang@kernel.org>
To: Zhu Yanjun <yanjun.zhu@linux.dev>, Zhu Yanjun <zyjzyj2000@gmail.com>, 
 Jason Gunthorpe
	 <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, Bernard Metzler
	 <bernard.metzler@linux.dev>
Cc: linux-rdma@vger.kernel.org
Date: Sun, 27 Dec 2026 08:52:25 +0800
In-Reply-To: <61870662-0982-44a3-805a-d2795f3ff219@linux.dev>
References: <cover.1797764032.git.geliang@kernel.org>
	 <61870662-0982-44a3-805a-d2795f3ff219@linux.dev>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.56.2-10build1 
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

Hi Yanjun,

On Sun, 2026-12-20 at 11:32 -0800, Zhu Yanjun wrote:
> 在 2026/12/20 3:00, Geliang Tang 写道:
> > I found these issues while debugging NVMe over RDMA in a network
> > namespace. rxe and siw allocate the device in init_net. The QP and CM
> > sockets are not in the device namespace either. So nvme over rdma fails
> > there.
> 
> Thanks a lot for your efforts in RXE. Please check this link 
> https://patchwork.kernel.org/project/linux-rdma/cover/20260313023058.13020-1-yanjun.zhu@linux.dev/
> 
> Rxe can support net namespace now.

Sorry for the late reply.

Thanks for the pointer. Your series adds the per-net recv sockets and
dellink cleanup, so rxe works in a namespace in the default shared mode.

But the IB device is still allocated in init_net (ib_alloc_device in
rxe_net_add), and the QP send socket is still created in init_net. In
exclusive mode this fails:

  rdma system set netns exclusive
  ip netns add ns1
  ip link add veth0 type veth peer name veth1
  ip link set veth0 netns ns1
  ip netns exec ns1 rdma link add rxe0 type rxe netdev veth0
  ip netns exec ns1 rdma dev show rxe0   # not visible, device is in init_net

I hit this while debugging NVMe over RDMA in a namespace. This patch
allocates the device in the netdev namespace and creates the QP send
socket in the device namespace, on top of your per-net recv sockets.
The siw patch does the same for siw, which has no namespace support yet.

I have also read Sashiko's comments. Most of them are valid. I will fix
them and send a v2.

-Geliang

> 
> Yanjun Zhu
> 
> > 
> > This series puts the device in the netdev namespace and the sockets in
> > the device namespace. The last patch adds a selftest check.
> > 
> > The nvme-rdma changes go separately to the nvme list. Based on rdma
> > for-next (51d3bd983).
> > 
> > Geliang Tang (3):
> >    RDMA/rxe: create device and QP socket in the netdev netns
> >    RDMA/siw: create device and CM sockets in the netdev netns
> >    selftests: rdma: check rxe device netns in rping test
> > 
> >   drivers/infiniband/sw/rxe/rxe_net.c           |  2 +-
> >   drivers/infiniband/sw/rxe/rxe_qp.c            |  3 ++-
> >   drivers/infiniband/sw/siw/siw_cm.c            |  7 ++++--
> >   drivers/infiniband/sw/siw/siw_main.c          |  2 +-
> >   .../selftests/rdma/rxe_rping_between_netns.sh | 24 +++++++++++++++++++
> >   5 files changed, 33 insertions(+), 5 deletions(-)
> > 
