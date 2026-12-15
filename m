Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362889;
	b=5iHhunpNtXLtsBwAT+DqcfXzm09w/gfJ1XEBB6j+y48Z+QCKQW1G0Y71ace2O0VoZN/s
	 CoLPFSUAtFhWXkRqPHhuiJulBK4nefgWPN23VKNyYRI/buPY5Dvw1yF3a9JwilBo5N4sE
	 TYDeRz/XsBNpDEuDboAnxIx0UY2ZXb5zJEa0zKUNKEH0MU42ayYeriXxdobV7yi/nFDFJ
	 J/JRBNPZ6DUMBOJuk5E9EOPE9PvuiuyROcZNBXhRn9qJCjyZIZUPkOWUxvdg0f7we6VKH
	 uLL7FLodqqu1JOFPLhPyXFmoPA3qFIlwk493BpgP+E1GZzspuGrXxlqyo0j+4pObOQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362889;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=amev3iKc8pc616Utrb7uJzAdCRkqQGYvqphVg7KQ6qI=;
	b=fvWSFM3URZUbOpkXfox5sO1li5BfJFmTfIKRQ7kFQrdxZ+U5l4oPModk8QDbQAhKBZ4k
	 uiohivPJG1CqMI10s71O9zv2ZJqVDYk9lrv+XJsUtcgUd1Vqp1AVzihOszhOjXueXJVg+
	 FMIdr68KvPwcHLeyVxtDmFLDyQgt7VV9FOuFcIO6EEWiWJ4Cr0AV5MnbdK71br03PHihM
	 4Az9Yc25ipPpvUV5Dudzn6ulvi4cXlS2h7Ng91dXy1NChratIqb9x41EbAGpqjnV1Sz9X
	 S5fRVh4dJbcOULPICbz1N93tv76FkvOSOG5Vlq3ujCPOZr6o3k/A3tPpXMm5bCauAyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah6Hcss8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47062606A31F;
	Tue, 15 Dec 2026 19:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ah6Hcss8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75871F01566;
	Tue, 15 Dec 2026 19:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362888;
	bh=amev3iKc8pc616Utrb7uJzAdCRkqQGYvqphVg7KQ6qI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Ah6Hcss8rT55UlU0Fi9aEYTFQwbiZ3Rpv/J3Qk/dAX1sSYLzBfbwfGHSLkGHalu+W
	 CxydffYcRaR7zrajqhAj4ufoGXZ1uVzMkCY+zVa7Vlv6LiRkctQKqlflQglbh/soUo
	 /tiVK5+kOjH+keiF2s0qzaTzTBLKod06vLK8EO9FJi8ro7FB/9j/CF74gjHR8vkPg+
	 hL+9xgBYb7azyLj0MekAIUoW6SnrwdQAd0I+N0ctCEN2FvbNhu7lH2Yf3J05vaRByQ
	 MO2cS5OLDR9WMIIKzLO7OrNtlx0M3RKDH8sBdN5W9UoVmDLYHpb2QayLMHjVpiDxTV
	 vUhcUOk5H+yaQ==
From: Leon Romanovsky <leon@kernel.org>
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 =?utf-8?q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
Cc: Moni Shoua <monis@mellanox.com>, Kamal Heib <kamalh@mellanox.com>, 
 Amir Vadai <amirv@mellanox.com>, Doug Ledford <dledford@redhat.com>, 
 Haggai Eran <haggaie@mellanox.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Jiayuan Chen <mrpre@163.com>, 
 syzbot+96410bbea3c2f06f292f@syzkaller.appspotmail.com
In-Reply-To: <20261209131052.1265957-1-omermetekaya0@gmail.com>
References: <20261209131052.1265957-1-omermetekaya0@gmail.com>
Subject: Re: [PATCH v2] RDMA/rxe: hold req_pkts lock in get_req() to fix
 data race
Message-Id: <179736288473.129969.11667173308997345100.b4-ty@b4>
Date: Tue, 15 Dec 2026 21:28:04 +0200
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-d2b70


On Wed, 09 Dec 2026 16:10:07 +0300, Ömer Mete Kaya wrote:
> get_req() calls skb_peek() on qp->req_pkts without holding the queue
> lock while rxe_resp_queue_pkt() concurrently calls skb_queue_tail() on
> the same queue. As skb_peek()'s documentation requires, callers must
> hold the appropriate lock. Fix by holding req_pkts.lock around the
> skb_peek() call.
> 
>   BUG: KCSAN: data-race in rxe_receiver / skb_queue_tail
> 
> [...]

Applied, thanks!

[1/1] RDMA/rxe: hold req_pkts lock in get_req() to fix data race
      https://git.kernel.org/rdma/rdma/c/3d620a7ced014b

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

