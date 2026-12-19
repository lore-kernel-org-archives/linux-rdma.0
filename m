Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685307;
	b=PquyRY5VT3cest9QpPDhpBWjfs3/W98HZWHCHhT1AV21wBQ4ZYAUhbfqUTYTyOpvXVkO
	 FJtPjb1ghpVBHhan1tuqb3fkU/eDZ0P7bKpHw1KcQprslp5MZLR9K6Wze7N5GTHBQhzHK
	 9FEJhq7d0YGVY4n37l217zdzOP/xbE42zj9aCY6AqGn7ZYlyBxCCGKyYl9XvzmcKeCrFx
	 QRpjxPOucqeIkPqza7U8r5jLtG22SwWmKQYOWwpYi2JlQzHAVepBRPasBp3+el1xQgY0D
	 EhaiQK01Dm57tDeTbaLqlRu2TxWaJEiG8YMo/LOBvaoNYR08Ie43en0KqQ8MifJ9LXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=WqArkTFmcF6qYfWd9CZRVEXQf1qMpEAEY8+OykxLsvA=;
	b=mER3qwVAtq3Qxwb8sJmueT/DmGVmBdaj6RkbHmOR8Xl0FUdq+lx98Xr6I1E0nF1s5adw
	 YhfgXO4VfStArG/Qr+wF0903wmQJUdkSAQwLUPUPj382g8/2PUHvDlYIyNXjWzCIHpoNY
	 1F2gADbLDiByAikY7gqHTFQW4HbfIKkDptAGGEbxqWUuH2W7kziy2ANdGmRVrDKrnD160
	 VbDpYgK5pRCBIywagp71gusyC5Ndv2xOhWzzIO/IuSv/SWig89mLW32zy8EshGqZMH3DP
	 tk9MszgBEB+oF2xQbFwBjOanrdLpZ6WqczR4xcmB4YjYb3xjDsqFdFd14ePObPJ0OYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiySYZt+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33288606A32F;
	Sat, 19 Dec 2026 13:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiySYZt+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84E251F000D9;
	Sat, 19 Dec 2026 13:01:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685306;
	bh=WqArkTFmcF6qYfWd9CZRVEXQf1qMpEAEY8+OykxLsvA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XiySYZt+K/Wxyo6z8vNUQwKwEvX2OncxGCj4fEL4XN+nOAKC53bgZFICK6jjR2X4Q
	 86Ce9WuS1KoxsorLDE9zbCshGumdO93QoSWdd5mhnf3D3zkyxbrhLaoVIvo4vzoTiL
	 KWcxAlAARJd9S1t+TMg1tChlLAj3FVWm/HxqCVAN3dfINvUw+Sb2XH29tHrKqolEDx
	 HyC2c/gG5qIsVWD0ErBkdo01Y/mzYOE5F0/gpx6OFL6UiiL88xhnTQSJPVCCvYzAuD
	 +0PlGxJ9b182mBOF4Z36egXDQrlbTKkLM02thNGgkiCpDzXj6FU0ziVwPUtgJco37d
	 ipIRd0SHtTjeA==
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
Subject: Re: [PATCH RFC 13/83] pipe: don't request a full page when less is left to copy
Date: Sat, 19 Dec 2026 14:01:36 +0100
Message-ID: <20261219-eulen-manisch-gedehnt-19b1f375910b@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278531@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-13-363587629cf2@kernel.org> <sashiko-outbox-278531@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=331; i=brauner@kernel.org; h=from:subject:message-id; bh=WqArkTFmcF6qYfWd9CZRVEXQf1qMpEAEY8+OykxLsvA=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoAx85n42Yd/1dsFKGlIKdeClDnTM5GtJLjUq rFsruyQVzCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAMQAKCRCOsFbVPuyx LZtQEADHcK/fIBkGP3Rr+nNZbJQWJPRSxFDyr8shM/RRg0mNEFaesu7LyxFxCIta87Zk4XtqKHp z2CeLI9x3ZDgpR7b0GKgLaGJvrrZZA2BmXNnBuZiUHFti+qI88McGbKGCS6RuEwivBCtYQkQAAH 0FmKKN/bIjukBShCmGhRg/VbczKeijmeX6A70HIO+lWTXk8cSQfI3RSV7eWzvicPKPhkITKgeun lnAZs82Ovx0zu1oNu5sObmHz/5tgI2i7XT57WVX9yfw2BtVejqcwJXN2m7nB5UscCwxy11z8fVR uEDVytGUuf43zzZsTZENxNv7hWRrHmP1o8XTpXOvdBmxvUK35BG7ykMn3s5YOzpzc1T7BeeLIm2 MGtbJMxuSoHLjMCQ8oibWVZMnyF5w4HKc3zdn8Aq9DL6MYxon8jaOJDlDuxfnzBJQ3eBXpD+Trw ErygNx8YGd7lze65ZLKNNxOQO8mSgoZYP35TQsb0PtYLCYOtZxm6hzr7dG1rQmUsp1J/tCQP2Xl of2JzKK3aogJOqB8UXvloGgkE63MsHyZ0SV0PTZU1oXgYumsEMWj9Dsf+M2kn0lsiCQSt9bWuBx FfRxATr4jzudlzIOk9tLCLedqjgm+kxye2iCHn0yKL7vPoZWsMl+aGtRBq0fWsoCe0wAy91y/n7 KxT92Y34Eua
 wh+w==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:35:09PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Should this redundant loop iteration be fixed in copy_page_from_iter()
> instead of working around it in anon_pipe_write()?

Changing copy_page_from_iter() for every caller is a separate thing.
This patch only cares about the pipe.
