Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418474;
	b=IeOrqw1f1KrB0l84dPcdP7KV+24DY1mj0LTe7qaPgerm9HIWjElS/rK4hDybGq/l7piT
	 2294UTq3Vz4RzSD97qfTzqG2ibW+MUoDo9Z/bDJBq4LTEt7o9vYBNeJwqO+bZzDp13J9e
	 uR43AxS7tMTuAbta0AGZn4BxpMgoP1YKJOE6RGuuKb9rwAtJ+f4EWwjsonKNC3EtIIpFx
	 ldoo9aja9zlUS3GRlgOpkblIUC7RDIhxFhGa7rvdW1DXUMwVrNcms+ryJT3FVVU+15eMR
	 dpod+gkyyWIyvT5ReZqz0nNSCWUU0cSPRt+XWXh+eAVf5emtcZP+rNNI0An+81fqYzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418474;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=3TgLhmM9oL+8xouobJlunNedNwzBzAhNYSVDJi8SJdk=;
	b=k6GI3J6Nu2+CNFeuIrzuXTqGOxo1EmoJjTNIUEf0EhBF5w2DH08EnCsQgD36ahDLRvqw
	 /TrPp9wvAMBelt07r45YLb5p6z0IOSK0C0bHsVjUxBFVVJvylENkpXI5aqXumC32Vej39
	 zPFN+TpdpSYZYQhdpXGW+YeUmM4zJ0nACr5Hshx1fjcR1MQv3dI68TYIJTqIPJxO79Su7
	 SyAsRwSzPP5tFNDvXkjFwaoagaHh4QhY/mnDeW18PJ22OCnhrsvEMGtqXVFo+q0MDX+c8
	 X5IqSVp+O5t0c7jjPbJ/5MVPXNmo5cdE4dRdmH2sFzYoa5yu0oI43C2rtm9wQdm99Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIBc9uJv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED00D606A686
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 10:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TIBc9uJv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB80A1F00936;
	Wed, 16 Dec 2026 10:54:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418473;
	bh=3TgLhmM9oL+8xouobJlunNedNwzBzAhNYSVDJi8SJdk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=TIBc9uJvEUZA73YMIjiHk7YLOzTVRxxKeoL+qc/3tM/y2rt4rTkuXfFLL++8tSRCC
	 TsDldIo81RWTzOcHLmHzODl/8Hw2DC/hF2tuwcSOrG+92sg8aajIN478bDw4v6awSD
	 y+Q7XRqJH2hJpKK3VwO40cJ0eCmA2a7Vq4k4KCTLVGvQ0GJHCno+oMmBkgsKDaE3WX
	 xBtWY6Wl8PZr+Y6joTXPgM1oqef42/xBiOLr+/NO1pF4CC1QrxmXtPU59fchEKOLTp
	 pOZDG0AIv44CKD283tt5765/gMXLYOyoMaTZpkzKmo5zV0KSBdFVqUaUn5XbBWph+R
	 FAL22yjczGSIw==
From: Leon Romanovsky <leon@kernel.org>
To: Thomas Fourier <fourier.thomas@gmail.com>
Cc: Abhijit Gangurde <abhijit.gangurde@amd.com>, 
 Allen Hubbe <allen.hubbe@amd.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Andrew Boyer <andrew.boyer@amd.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261211094810.26587-2-fourier.thomas@gmail.com>
References: <20261211094810.26587-2-fourier.thomas@gmail.com>
Subject: Re: [PATCH net,v2] RDMA/ionic: sync the query QP buffers before
 reading them
Message-Id: <179741847019.244665.16829793747048045566.b4-ty@b4>
Date: Wed, 16 Dec 2026 12:54:30 +0200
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


On Fri, 11 Dec 2026 10:48:09 +0100, Thomas Fourier wrote:
> ionic_query_qp_cmd() reads the query_sqbuf and query_rqbuf answers
> written by the device right after ionic_admin_wait(), while both
> buffers are still DMA mapped (DMA_FROM_DEVICE); they are only unmapped
> at the end of the function. The driver may read stale QP attributes
> returned by ionic_query_qp_cmd().
> 
> If dma_map_single() fails to map hdr_buf, it jumps to err_hdrdma which
> unmaps hdr_buf which is not mapped.
> 
> [...]

Applied, thanks!

[1/1] RDMA/ionic: sync the query QP buffers before reading them
      https://git.kernel.org/rdma/rdma/c/00beefb7c43778

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

