Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685927;
	b=NrbuUKbVDMDZbOFIKudc9m+kviMn93OTJTGPXUFvG3wWQ6Y9/MZV0hKYidxQKwj+6nS6
	 L1v7ibnGwaZPsLRAjRxw1ejiNko4pBEs50n6qVumcJjcWTqLTUjhYc98zwknGis1HZ3G4
	 WS/0oyIzlMK5xhnosEUHGbrfou7Xhol2X0k27efmdchgVrRBMhp/y9OtrbzbIHmSEGMcm
	 ys6ePzHaKOsqKpoCbESbLkidBM7zJdRQONDqSztIjzdpFVIf1r5mKZDIw8WILU85Cbx4a
	 HOLESyrvcxr1WBc84R8VvqofLDB/MNjnKNPoz3xvcSDUie9BNoZPdRsgUcCpl4pnJNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=ughb3eAwu1/64jdaJKPwHAcKGqvilU+FoqiIYckQK0s=;
	b=xhWGVwqQXBYEbPzneyiwa0lZXYawM9grnPQs+AbhUQhuQgYf5ITeGpCd0q7Y6rtrAI4x
	 +I0Jfxw7JzCDi8XnIKFLlDPvOztk7W6qWspxZ3LRVqeo1KrgjUaWKhoYulMZV8Iarwlq7
	 lmvtaWUURFyHZaUCa/6FMuRsLVTP0oPdn25+DqTEHLn0ERl4LJU69tbjWiDzaWNQciVb8
	 I2yQI+KIYI7ZLUl0TqudHw9QvPHt156l1XkSaCr53KRjPoBnVqdWuMTcasNiwywZcI9XY
	 rMNQQiW+9PFADVM8pn+7wMfnXYN2r6SMU6who+YHBS4foiL/NlRQkIiSiYbnFzfiRpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIVFJ1F2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D572606A32F;
	Sat, 19 Dec 2026 13:12:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AIVFJ1F2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CC401F000D9;
	Sat, 19 Dec 2026 13:12:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685927;
	bh=ughb3eAwu1/64jdaJKPwHAcKGqvilU+FoqiIYckQK0s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AIVFJ1F2xIZTHJdVq3YcpYKBrS/vwl3L2vbpR7p3Is39Pew2eqK9gs6QpE8t3Mvgr
	 BcPt7NDrP07cmObJCiBp57DYSOWdzfTCsHC8FO1f2b90Ctw0YoRHNiI9bpHRP+C17N
	 a+iEa/E9cP77M4l0vet8gwbY3FdL9hmhYYDDzCppGfdwkUvcc/tSKFNLUd5qbWrNEg
	 g0pxuKdc4pBRbSkzbUocc22rSgKMxhu4hrqlx3ne8X9aVUHqUPRlBEJ8T8ZWhbWrEK
	 /ugTOdohmFYFeEl2XDDTK4f4GGT4Itl5UqavbBJkRnSGm/pQGuuVWDtskocOlIWN0V
	 u/1lTkw69YQwQ==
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
Subject: Re: [PATCH RFC 65/83] pipe: bound how many buffers one lock hold walks
Date: Sat, 19 Dec 2026 14:11:57 +0100
Message-ID: <20261219-haifisch-beckenrand-ironie-226320579316@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278606@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-65-363587629cf2@kernel.org> <sashiko-outbox-278606@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=688; i=brauner@kernel.org; h=from:subject:message-id; bh=ughb3eAwu1/64jdaJKPwHAcKGqvilU+FoqiIYckQK0s=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoKeU2DC4w3cio7SJrkExLI9WzYFGB2zUCQeC 7FhbRAPcp+JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCngAKCRCOsFbVPuyx LSMaEADWCXR5xKoqORtFKCpGdnI9F39tGWpVv+OlQHVfMyytK8gZAsz31mSMLqnvm0K0G3ZxMaW iX9BbXXL+33uVN+4lPExdZvV4nP3UW0PDQcd6tiUjkihr59QocU16q6HBH8ig72Q8llIKJOypuk L55/e37OAacJ8bZMAgous/aOjMgGYH2p/zT66xjB24C7zJkijGIL+KzqqkcNbo8byuXEwvU6n0k 2Nj3z+PYFjYdcZoX7q1LyjN2xa4e2Yy05EfO+pbMe2K9/QMJ8yAyMYleAYR/KfEQ2gsga9l4jZJ YN/Ot/CE5AE9wXB0cHL6l0+gs6cjSOzcAskYsWMTpEg+eE9sjE3rovG8lqqouP21Vspm64xk6uY HwZ7+Bwvc8EQ7wlejgP3ZqtyuTSi0+O9RVNMuAeTvFZ+1/g5pGu4jIMYreVNwhafJcCM1rDONdu 4gPmhODoD66wbIKLdnoGAOfS9FaglVDk4dMYtjKIa22gsTZvyi5lPiux5DvlVlUn6LIcTh0VvEf I6hAwWvu8X+tF6SHUjpr2HNUyLH+jQxjjUijztjvHWB+MfuaUNQpS+CCX5bOwZLQsRnFjCs/N7J 92wYSW7eS13IaUIi2soF7QXHF2vIfHWmh4xbB6jQLAzDP4lIeKzeX5pGd+lzuegK34ufWEaQRa1 5TBG2egvrk1
 Mt2A==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 08:02:18PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Do anon_pipe_read() and vmsplice_feed_user() also need to bound buffers
> walked and released?

Indeed. Good catch! I'll bound the buffers they release too.

> [Severity: Medium]
> Can dropping the lock and waking writers every 32 buffers cause
> significant lock and wakeup churn on non-private pipes larger than
> 128 KiB?

Intentional. And wakeup_pipe_writers() only takes the wait queue lock if
a writer is waiting.

> [Severity: Medium]
> Should splice_pipe_to_pipe() and link_pipe() bound buffer iterations
> instead of bytes?

Yes, I'll count buffers in both loops.
