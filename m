Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685591;
	b=TbYuPXqYJ9JnwS50zez/wJ8A7+rmgzPCqDJg1xgQotGdx7Wuhk99CnpzAXGn0assz93r
	 ffG3XgcZZxMPnlQjTvUPfGGp8gCDG2Osy1+gh2IPof9/QXVTi1HWq502qOxatf079bCA7
	 WtjS5W/w4rCptPNYvVvXCp3sYezWpUAUiLzW64sHbdRZgn/NJgOIa0rDJPP5W9NC1F/RV
	 yvUuZqFV2OHFgTfbyit/R5RL2OxImO5GsoYo9TtErIaOZYTV0aakhWiEjqS/dL+FcQ29l
	 cteSVG1TqyW5uxNIh2MctQFDo++rp+Rf8rPG5DUyE1MqXLEog7+02Tljg4UJ4gKZ2tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=RDa7E1puLLpfrcCbx9nuGuOmIsJ0dhrGOUqXquoRdYc=;
	b=nUBuoKjPuMzBghttt+WboSINtqtp1Wf3OHRpYXE1QdbLzXgNv1yEVWzYM0pBKGCLa4da
	 1GxsfHVdYWPhA7/QjaECdPSMGPRbNOZqMJbHf1tKQox8kOqvyf7SpLn2i+e0cgiNGolCv
	 ov5TQypBcQmI4O7MDtzJrSDLz1lP8wSqHuufKy7IBjqhfJrrGMB5ysV880ZTUHDqEY8Ej
	 KtdRpBrmQkyVAI8u8JmG36BDrqTheSrUj1l1/XHCQqAx6Jt5tFgU46brodYbRYWWG9RvK
	 7MgjKjORcC1Sf0cLMlNwYJNktGg85UFKu4gYFNT7wRZsfj6KBTSQZq7FENZP3yWZTzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh7Zmhkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92FD8606A32F;
	Sat, 19 Dec 2026 13:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sh7Zmhkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC5D81F000D9;
	Sat, 19 Dec 2026 13:06:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685591;
	bh=RDa7E1puLLpfrcCbx9nuGuOmIsJ0dhrGOUqXquoRdYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sh7Zmhkp7ljkIJUYilo1F/TIXbfAvhkOv03hlaqofjym35Y44UKVDG0uKONgUBILc
	 NDYG60cR4pHAIb29I31eINXH6SgCsSlnT/anxQ9ZkeD7MFQqOU65S6jMpU1GY/yH84
	 mP8KcgcLFWnxVOfkKs/kE+VjS8ELabKFwof5gG+8fYDGEvNospzlJBQeYEO0/u0XwK
	 Dwd2rcmWn2WCVLQ2/cWaH5QHJJR548gKdF0vVwGaHVCMGrNx5p3y5mO7twzkbtSEwG
	 pq5qJ6MglOajd5PNGIRhgA/B8NXbnWV0u7oMl/vWus9hmunJOaAYg1wYE6f0r6KhJR
	 qX6OppIBCtfMw==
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
Subject: Re: [PATCH RFC 45/83] pipe: don't take page faults with the pipe locked when reading
Date: Sat, 19 Dec 2026 14:06:20 +0100
Message-ID: <20261219-besiedeln-pfoten-huldvoll-8b63cb34ff4a@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278597@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-45-363587629cf2@kernel.org> <sashiko-outbox-278597@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=608; i=brauner@kernel.org; h=from:subject:message-id; bh=RDa7E1puLLpfrcCbx9nuGuOmIsJ0dhrGOUqXquoRdYc=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoFNn+Ye/paW1E5u+S5yYbaniFGSmiSq+xiwf japmzltP+iJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaBTQAKCRCOsFbVPuyx LRE5EAClN/0A9xR7uduinAR7TWnVFU/N6mIrs50KD4Ty+Koj7OhUa/XAoaN+ndmovTIVI6iX+VU ZvWs9hFvziA5ds2xltDM6aCTpEFNgzb9CanJ4OavBB+xDI8wQvLk/qBxJKK0ZVZazwVvD/iSWWI m+7btjuhbchZibY7wCRhWMiPMx2e2lwzWclygmtXgwzP+/J6cDucXF8iMrdlbLsn0qU9twyxVyx 0MJXUOni+8XhlvMsIF/KkgFz5ASYrTJ/DQ0sefUrg/c8k4WnE0UrPe18MW47Zxqb8IOFTOOKgAh +ZuoEWGUjWZUXgpFJw8HnUyHCXXbY16y58iQoMvTm41u5LdPogqpCwFPs+Uccp9PGX3pusEE4Z+ 3FMBrsplUQOR+fTKKtdBE09R394We51fwurIzln8DgYKHfvXcD+278Ra/ETThDlZq9hZpqaVOay Jxb1dv2QbpPMfDUv2p67Mts1wq0MRCN2s7x4zIofBjt4MgT3rihYab7i47tGvDXYcZob9T/3Bkg BqDVugdn+p7B814zFIA0PyqcZ1sZfALILC2nRZTmv0PF/pBE7DghpO+a6p/S8A58JBKqQHjP8S3 maf/AHYbNIy3ZmjJS7wpVf9HUW9IEouIdsVpdFsSz9KdO5XT5vMccYbGskyQcrLHeqHUpm09cEF zK21Ow/9vDB
 rHog==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:57:08PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can anon_pipe_read_unlocked() keep looping and consume bytes written after
> the fault when a concurrent writer merges into the last buffer?

Yes, that's intended. It's less than a page and splice() does the same.

> [Severity: Medium]
> Does skipping pipe_buf_copy_nofault() once rd.unlocked is set cause
> watch_queue reads to thrash pipe->mutex and pipe->wr_wait.lock on every
> notification?

That needs a read of notifications that took a page fault. I don't
think that's worth a special case.
