Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365295;
	b=Q0v7A5C3aElT8PnHEddpFQVM1W/gJzbaFPiN9ycffVFFsj7RtTkVV1ZuZk3g8jEcxlmc
	 vhOq7cFOKnqtTn+c58u+LyQER3UK/dzhP1COG6jahvjQZ6u26UHv+wSdLFI5ps6sLvXO8
	 HMMA0izFEQm+lxT7TYe33n2rVKImFaQHoM1zubSBPfs9qRQg9bj3E1oemW5O6X89WbcqT
	 4ugr16BqOpdNvnJsWEV3Ko5KQwaqNLfpemRi0wxHoimMAPeqPqq7EmY2Nf+7q/Bzf/YsN
	 JZSmEPtsqhB4Qf0KvpT3yjPUJ89himEcPRbTNXR/BN65A7kgv3B+oqy0OMXUZJIBm5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365295;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=tYys0/iKBOUzgGAQ5Kdw9c1P1XIYtaK8HFUv2rWMse4=;
	b=BuWzmAXb4/kNXeFXhyj9D5DIfYxEUno+jWyEaxzQb1WfGuSa6GWFKlC35EY8x7lnBQso
	 rU6dAhHd1TOO9N0imGARmy1FvCA7w0tpQQmdf//ajTuAkXXpBo3ylgNJfyEl9rhrJ6zpE
	 bYJ+BGc1YcC84u17LB7tsZbXouILyGAeu4y08/YkBd3kQ65Bd2/Y8/zzcOKhdMddj2rHt
	 HDfJlRc8AYHoNqJXKsm44dHJ5ECZFOsntY+oV953UlRQzj5gmiJ6kRjyQRPxCrYnXjXp+
	 jzhcd9EpSEgPagff/37osFsHrm3pKsC0GSdUPyrk+4KDNpAribwfdcxpWttZAW4/m0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nqz9BNl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 621E5606A31D;
	Tue, 15 Dec 2026 20:08:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nqz9BNl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ED441F00936;
	Tue, 15 Dec 2026 20:08:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797365294;
	bh=tYys0/iKBOUzgGAQ5Kdw9c1P1XIYtaK8HFUv2rWMse4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Nqz9BNl0fQx/ZJc5XfP+acf/p0xHv+Hv6Ij5KVo/JoPPioaBIW1NvhJKcjXhkeRsl
	 tlmZiB8xvH4Mx6/XVIiUWmkzsw9f6PCNMHkrCXn1CJnCQ/5/a/B660QVft+BOD31DW
	 zijgDXI767nWUqpwlakzOvaYjdfBHcAl6xtcLhgqESrXQvjJHW/hpg2WPfObKocyhw
	 7dqP5WtYXI4kFElR9D9Mu981doCCQlBbe9SH6GJFpehrXD7NOvWRXS3twBIEX7AJbx
	 ovYRkd+J9Gbv4TIDyu6gi54TIP7vGSnr45IxelVA40XBNBXk3ISuAgVHhTrx8TtAX8
	 I43WmlVzxdlkw==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Jiayi Zhang <zhangjiayi1014@gmail.com>
Cc: Shay Drory <shayd@nvidia.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+9a9d0804227064a915d3@syzkaller.appspotmail.com, 
 syzbot+4b630f5b31c39d869eb7@syzkaller.appspotmail.com, 
 syzkaller-bugs@googlegroups.com
In-Reply-To: <20261211034600.1294489-1-zhangjiayi1014@gmail.com>
References: <20261211034600.1294489-1-zhangjiayi1014@gmail.com>
Subject: Re: [PATCH v2] RDMA/cma: Don't touch the device when cancelling a
 route query
Message-Id: <179736529051.142354.2147638558440653391.b4-ty@b4>
Date: Tue, 15 Dec 2026 22:08:10 +0200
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
X-Mailer: b4 0.17-dev-d2b70


On Fri, 11 Dec 2026 03:46:00 +0000, Jiayi Zhang wrote:
> When an RDMA device is removed, cma_send_device_removal_put() moves the
> ID to RDMA_CM_DEVICE_REMOVAL, delivers the event to the ULP, drops
> handler_mutex and then calls cma_cancel_operation() with the previous
> state.
> 
> The ULP may destroy the ID as soon as handler_mutex is dropped; ucma
> does this from its close_work. destroy_id_handler_unlock() sees
> RDMA_CM_DEVICE_REMOVAL, leaves the cancel to the removal thread, and
> _destroy_id() calls cma_release_dev(), which sets id_priv->id.device to
> NULL. The reference held by the removal thread keeps id_priv alive, but
> if the previous state was RDMA_CM_ROUTE_QUERY, cma_cancel_route() then
> passes the cleared device to rdma_cap_ib_sa():
> 
> [...]

Applied, thanks!

[1/1] RDMA/cma: Don't touch the device when cancelling a route query
      https://git.kernel.org/rdma/rdma/c/5ab3b2171331cf

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

