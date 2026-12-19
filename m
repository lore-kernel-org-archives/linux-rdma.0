Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797684893;
	b=AHvvAip9EqJmfq8Lkrhbs38V3lVXbfwuf/CczQvcZWvLqZFWn6n2JilFdiDw8Dghgr+p
	 Z5giANdqgAGtTXMXL5pF7sPlc0RmudBHHPZy/ZjZL/x4eGL8V+5MEh9zNS6KbbEZTS2WE
	 5eOL+SW8ypikSAfgBUE1tdLtfeUpyrbTLmTDoejgLztWEYtI3PS5iSNyhsvBoAcfwNce6
	 /diJjn0fG/ugkBIOPyN/PrLf2Ev5lV/42O7V7pDwiRcodTVhGtIQf1hg4+v7KPejcEnS3
	 603XNT8h3uUloeBi59+RGysDLMTHmOrUDkrlNDvBaC8akGzl+gZtjobaG0bkDhpwSWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797684893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=Mug4mR8wdOcaUqsCItrnySe6coP6YvtNHuvoJmuFIgs=;
	b=EhqHdYMxbZCugZs7X2XWvSvXBC21r1WCVRVzwa9WnzWJWWcYneSWcSIyw7RmO/DK+o8S
	 76RSFPrm5Yfiyk6awgoywByTEV00QZdK98YafURWYSQcpWZgrJkelcMR/YFB7by/zSjuo
	 g4waC4jA7d5ffB25pr74ForU/8E5R4uFJRhFzCHwa3dX1x3TTydZ+3IgJEOYsvXR3swMg
	 2j33Q6zw0/q5D0saO9CURrmQwO3OBMdpyfISXt82gEpkOnomyD9OA+DVFr2PzI7/DYHo9
	 8yKgDQDzFITmiudI0Pu+uyZCRlUPHQKS+sQsRiqqayeqRO6+NG6WrNOISMs5SVDMfDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjIU3IMb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF33606A332;
	Sat, 19 Dec 2026 12:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjIU3IMb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D38341F000D9;
	Sat, 19 Dec 2026 12:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797684893;
	bh=Mug4mR8wdOcaUqsCItrnySe6coP6YvtNHuvoJmuFIgs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bjIU3IMbSyVYyr290xtU3X3r81EOxCK+rByfi6GpwZVaSJKc3jJZy/yBCI2Jcp4dT
	 Wn7o8R8BcvOg7OWwgDAUovH+8akkPxMfY86GYnAr6wxbaCJxI+Fyir4MEFE/0Gw2Ry
	 TRhrBM9rtmPHTfqMU8Ls4QfK75LlBYGmgt1cFA2f1ztQB/JD5uB79ftsm2iM0YxHuy
	 hk6s/U4O0v4pt79ZpRShAO67/x5h6p1dyLDCEpnx72JiWX9X59FnnO8pgutn8+9vim
	 uLF3hrGaR6LK3W6pTidL3nwrhe4SWyr01vOuwNnETeBoPcDsUhkP85sb01mLDLny+o
	 n8EVpioPaSSTg==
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
Subject: Re: [PATCH RFC 04/83] net/smc: account for the first chunk if the second fails
Date: Sat, 19 Dec 2026 13:54:37 +0100
Message-ID: <20261219-voraus-siebdruck-erinnern-878673f5cbb4@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278538@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-4-363587629cf2@kernel.org> <sashiko-outbox-278538@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=286; i=brauner@kernel.org; h=from:subject:message-id; bh=Mug4mR8wdOcaUqsCItrnySe6coP6YvtNHuvoJmuFIgs=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJn6O7d9jChDiNNizRrxHOcUExzMNyzflKot84 WjiZlk2KY2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayZ+jgAKCRCOsFbVPuyx LYJgEADHt206igLMgaEVWOh9d5ZrC3DCrrBALL5tgX/PQiPOQwkVzXADIxbLK0kOJjSTZ3d4Ca7 SKdQGzZbMve6dccOnD+Jzj+zFTddrnRHDSKlsbErZlHuufBQnWRG0P0rtXsBf5aeCToYOfUKIXI XnqzcAu8sWAn5HhhgcsuZHHRcCehTDi5vT8GSTHwHc0DuctESNC/OEaGO8QA5PXFKbmWiO+j7RT hDeaKDQ7hVZfdLynoOGKDTx4J/c1N3Z0hwRmZtvl3Sr1Ah4XzETW5fBYyMruwl8BWiMlN2Gkit0 fK1rUmJZ3q0DMoZUYx9jcZEt0ZSbsOF7JAKuXDiPm3/okf4pwOPkhXL5RGC7hmgJK6J79gk4b5Y hPMZKsAiJL3F5lUQySwcrbb34lRwdCDzaoN3hz8LkNoBYCrgfBS/dgeyxrkbvsHoTxG8VbvIDuH k+GLRXfq/xiuJfEwC87ukhsq8nbMRIGj+Rd8eIXaSNVHpGae1jfrwY6MmophagyfpRIxxzjNHcb NN/DWbYCGmafD4hw+4Spb1cr2+t+DoGJkmVNhCP9VRn8ESIkW7Q4Z320yS+UqqkvqR5RC+uPc00 uW8lhhwq22xM2QlAtk4hFmo2eWaS/hr9IrEZJEmMhpXZ9OApJM67svhJKmV2IskmjrnbRk2QoUB jmWxOfGX4SO
 Xbnw==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:37:51PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can breaking out of only the inner loop retry memcpy_to_msg() with an
> already-advanced msg->msg_iter?

Right, a recv() has to return once the first chunk is accounted for.
Will fix.
