Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685753;
	b=KlZ5w2QDCYkVVyouWcwG7EZuaybz3LWl8aoTxZqYcj8FA8ckluoctIU06SrnyD5FzEh2
	 au2bEh49LsMMbcjkTrnn5NCmKqJEjULQxzvWpqgHL3YD8NRz0121N4MTdKbW87qh44yN/
	 vOp9RutL1qzUQwmLunO59yzHgID2IrOXaHHeKw1+ClbyVlKAT9Z1SC3Jk5Pl6V6cs4yPe
	 e1/y4Yxkj1yvp0BoeeCBI2ObxClYzLqWFSuF6U3FqoWKOup6M6+cHEZ802jiXEI2W6tBw
	 ZJ97q6Lxh4c+Hecdx/AErNLFJicMskW0CNVwkqzIdGGhzt8bI58JKPYtG0XNy8OHEBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=j4MuFpGH+XsBWBPOYY7hNNzPGXmC7z2hFQ/HmYR7FJU=;
	b=kiLoX8LqduvAEVgDxKzP9cDTJT1Xi1OZmDLPFq5f/tskZ0mA+HcI7iqwmzpDA0rZv2jf
	 l4mGJakTfv7ZhgMCglXdup0V66nvHh3nXQng5wxkgyP5qu5uAA71L5RwZxEJwF0U/GI5X
	 cKS7pSxRMcMW3EmS7K3XyoXMLRV8Jn5v2MPP76sP7lhcQgAc5YcUj39eKIM+HkoIa516t
	 tA1UWPlnH3RcApBs6gaIy+Nj2SsOSMKy1WdfL+9F1yNMQkdmWqRN9k5fDsvvFrHQGt0aG
	 r1lCa/Gyh0u5fnS6HiXR/6Y8hevtMQEGto+ZrVLqZ2nbgclVazxGsZMsgLMzMVBVtCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6VEvknb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D69606A32F;
	Sat, 19 Dec 2026 13:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6VEvknb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADC771F000D9;
	Sat, 19 Dec 2026 13:09:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685753;
	bh=j4MuFpGH+XsBWBPOYY7hNNzPGXmC7z2hFQ/HmYR7FJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B6VEvknbcahFoqen1yPJh68PDa82xaFBvz0922IZ21plKjR/Gz4ZzvSA81oTh1vGi
	 VnuWVyMxzl2Z7nTV00wSVqzzRxNyfYbH5c3S5/ngqQcSHQGttdwPFtvaEIByLkZDon
	 umoE4tEjhqjnre3qSGjHt9Ws7zuU4bb7kpRd2LBBlA4W6nQG3d/tTZE6XXaMM3/8gd
	 42W78nzYnfovSdFdwjP8j5mDT1hxsWpiYdj+k4asEsaOL0VTz3LLy+TeSIuzuXWj50
	 bKO0e7YqSU9C8OJC68cnUaqITx9RIW783gVljZzUVQ2QcXLhIEOpQp22Bua3w+XGkE
	 x6h1/VaHrL0jA==
From: Christian Brauner <brauner@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>,
	"Linus Torvalds" <torvalds@linux-foundation.org>,
	"Jeff Layton" <jlayton@kernel.org>,
	"Chris Mason" <mason@kernel.org>,
	"Josef Bacik" <josef@toxicpanda.com>,
	"David Hildenbrand" <david@kernel.org>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	"Alexander Viro" <viro@zeniv.linux.org.uk>,
	"Jan Kara" <jack@suse.cz>,
	virtualization@lists.linux.dev,
	bpf@vger.kernel.org,
	linux-mm@kvack.org,
	"Jens Axboe" <axboe@kernel.dk>,
	"Heiko Carstens" <hca@linux.ibm.com>,
	"Vasily Gorbik" <gor@linux.ibm.com>,
	"Alexander Gordeev" <agordeev@linux.ibm.com>,
	"Christian Borntraeger" <borntraeger@linux.ibm.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	"Eugenio Perez" <eperezma@redhat.com>
Subject: Re: [PATCH RFC 58/83] pipe: serialize pipe_fasync() with the inode lock
Date: Sat, 19 Dec 2026 14:08:59 +0100
Message-ID: <20261219-ehrlich-nahrung-eruption-0dfc4d170461@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278590@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-58-363587629cf2@kernel.org> <sashiko-outbox-278590@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=313; i=brauner@kernel.org; h=from:subject:message-id; bh=j4MuFpGH+XsBWBPOYY7hNNzPGXmC7z2hFQ/HmYR7FJU=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoHvjBvdj6g9r5D4u91fDKfpGvZkrIpJIhVdx UuiJbG15o+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaB7wAKCRCOsFbVPuyx LZKUD/9IfvTJpT4+sLbSNADMECFZQHiSAOQxWxN/OI2dPNHJjVj/V9lC1h9ifIaiDtRiDW4LM4i KI6cPYMkDp23mUUmbJx3+6+I+2fpp+XDXBFcA3uKmuJMvbUEVLfvrCjH2otYmTIp8SCY0Hs+2Vi +bXrCjgrkSocMrsDBa4vqHMPXoeOCh4J9N0Bfzz4HuH4/4ZQX7KaPVlE70/bknyXG2HVvmhUhXZ Gq2KmbTEgyjUoxE5JtxQOGIHTc2d95A1YlcU/XtuN7MhaSDl+iEzQ8HZqwenBNDvk0Pi0e+JmRS tFDpeXcCPz/FB5Bs747AduKjilbX3zGYyo1J7PAHHTW2ucmpHMbM+1Fa/eXOss3XkCrzYrwKbNj LA55PZOQAFsiwFzowdi8PisQ8I5QLs13NKPUMnPM9W/kfSkJzWTZggGgFwQRMyKh6B7pk+PMFfu 7oiypF97jWIKwKqGPY0qJEgGR/oCEuRxq+yIKoXgRpd7PoOgpijhNvNYyidbv7iN8aduQC0LTPn lYt5G105s7UZtIFRkIjFGZDuNycmonVyKp4UbFwp/Tbfj9qH3ekj0SzEHZ/OIkKKIXN45wj+nAG 43JFW74oRZtSPOaLY4t1oO4G8Jx0fShd/p1bmK9V5MRhCgjM0Ht/u4813+Mdw3Vq9QWBaCVKpGB qh9Xi/AUwfv
 ROlw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:55:38PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can taking inode_lock(inode) here let named pipes stall filesystem metadata
> operations and block FIFO teardown on remote or FUSE filesystems?

Yes, I'll allocate the entries first and go back to the pipe lock.
