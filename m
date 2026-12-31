Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707058;
	b=QPqhJDMywVdKD4n0ToIEc9fUeqcRh/nQ9zmDmQWXDYw6BtIynYmgDT5puZAzAKhL4oF9
	 HI8qQDtkqvBXOxHZkGyNhEdcuRKyd7NPG9GkWV7k2LJAsr4I1S1wgtd006DJd/iN9HjLd
	 XWd2RPFEocAzcptGnYqbUsWhw2y9IiptZwD41weBB+YC1ETlTzt0CmqnISgu/f0ppqFOa
	 5fjTtI1iTeTMauciiGs51Hwzlxfg+z+uvTpY47Tc/gFEx0zbpQFbo9JSyNcMslkXqjmc6
	 LqEfBnAla23ycVQbqMX/MzLKDVGbBsbcXeVsTp8Wp+UsR383vD9smq1IuoSO1T9MUhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707058;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/EY8ox30EEteY7oXmUkMVkMR+SOG+8pd8TEomAn2mR0=;
	b=4lPaWgvNPnI1/85SMuN1vHy6nrmPSRd2Q43F7Ywepa19+9VaNjxF7+Dskeudql5lI96x
	 F93V8PcTk7pIbVXXsyyO+LIL0YB/00Ex88CaR31WWRarWlNux0rGxvWzlYiryp8wUWq6H
	 eLz4FWFInLy70TDai5ZmBQVYu8PZcoE3IJ7t/0mbxrzYhDvxzlohbVSfC1n47MpDKS3yk
	 Oy4ktUXC1HkBpItM6ynQi9xrqFxpUD8E/kgoBaEQGr1pNJlD5OihgOky9yzlJ3/A5JO4J
	 S13/2APoMnlUuoJ4AOHqWAoGWnikKLPNoOg593HXMKtC/mrUCMIzorIBQ3pV2XrEGxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VHrrZh6B;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C348606A683;
	Thu, 31 Dec 2026 08:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C348606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VHrrZh6B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/E
	Y8ox30EEteY7oXmUkMVkMR+SOG+8pd8TEomAn2mR0=; b=VHrrZh6BDVD/EPH+BE
	W7vufFzTKY8MXYkPswbk1mGAN7d0OthLxpkPY7ajF0DorHhE04ebMiiWI9RI45U9
	B0HNxSqPows3spD0NZVbRsLcnLISxj6Wck0OX30CABcV+W65FpOnFGc1NFX5DOMl
	2sSU3C0PX+fDqqHd6+t/eA8y4=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAXnuVmFzZroofANQ--.56367S2;
	Thu, 31 Dec 2026 16:50:47 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Leon Romanovsky <leon@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] RDMA/nldev: avoid NULL netdev deref in monitor error logs
Date: Thu, 31 Dec 2026 16:50:45 +0800
Message-ID: <20261231085045.2923988-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230085538.GH20225@unreal>
References: <20261227095433.1926044-1-zihengw03@163.com> <20261230085538.GH20225@unreal>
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
X-CM-TRANSID:PCgvCgAXnuVmFzZroofANQ--.56367S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrZrWfZr1DAw17WryUJr45trb_yoWfKrcEkr
	y7Zw1Duw48AF40kan5KryavrykAr4vywn5twsrXr93tr95XrykurZYgr1IvF17ZFWYkF4Y
	9wn3u34akFya9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUUxpntUUUUU==
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gdHl2s2F2cG2wAA3J

Hi Leon,

On Wed, Dec 30, 2026 at 10:55:38AM +0200, Leon Romanovsky wrote:
> Please reproduce this on an unmodified kernel and return to us.
> Note that rdma_nl_notify_event() first checks whether the netdev is valid.

Thanks for taking a look.

Just to clarify the code path I was looking at: rdma_nl_notify_event()
checks the network namespace (device->coredev.rdma_net) at the start,
and fill_mon_netdev_association() / fill_mon_netdev_rename() still
return 0 when ib_device_get_netdev() returns NULL. So the window would
only be hit if a driver concurrently clears the port netdev via
ib_device_set_netdev(dev, NULL, port) (for example mlx5 or hns_roce)
while rdma_nl_multicast() fails with -ENOBUFS.

I only have software RDMA (rxe/siw) in QEMU and do not have access to
such hardware, so I cannot provide a reproduction on an unmodified
kernel. Please drop this patch, and sorry for the synthetic test in v1.

Best regards,
Ziheng

