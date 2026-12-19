Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685386;
	b=pxRW0LUqFgLurPkw6W3yl3hcPs0Sk9tiKejR+NyY/50JZvGAtNskyVOqiRpGde3e2XRO
	 GSm5T9MlTg+ycmzYeGrlpWsdFaBQGG9i0ox6wKx8uR+1gr6A967YKFnJJApDaGp4ig+8/
	 HO0tromjIdAetRDL2GQgXlrDIlS14Q16K2nWNNRp6NDzNKizAKebhjd6W+fLidCZzT+j8
	 0HQbogwXfhcM8X1cHtV+7mYIY+NyKwTovRUYOvbvoEOfAk03ZMRVJqkZV8YMa11qjjTCn
	 srXF5C9/0RN8cMIMfHxxdqGLVcfyEHU8FRQox5V/TT47MxvXpT954HOKSSC/hbltGtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685386;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=hymNjuCuSymf1RQomUHXdXRIVMzE3x3El8ivujUGThs=;
	b=rEaqAwtFfjNLWlb6dHr/QVJ7RwHzBsJPOXviWJ7QMIbdzNlr9zVidWtd3EBviUVOYGrs
	 xPZbO4mhy4K5Sc4G4Si4xrcUiqXqtR1KYEtMbmzTZbPMI7tnweiFazGm3OWEkoC9oT52N
	 rW8ThRiNb3w64Ttp491BgIeRrkYLSuWCoYm469r9Li8wJJtbVCEt9Yy1HqP4hJeT0rXUs
	 OJhyJAcNwHvjS0sTsIE2Uz7H4yWgDEvBprZkv87xI8HWQO0aW2xV3N2bWw3vtGjgrF6wL
	 Uw0VmsUrGnpx0kqwmf7XPO2yS388w15O37pYuuLN46Ei7+Yp6oJjr3J7WQMbc/b8dOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fux/NtvE";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9B3606A32F;
	Sat, 19 Dec 2026 13:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fux/NtvE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D499C1F000D9;
	Sat, 19 Dec 2026 13:03:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685386;
	bh=hymNjuCuSymf1RQomUHXdXRIVMzE3x3El8ivujUGThs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fux/NtvEEnhzbYKi91wSjsYYhCRXDZHjVwVzvJMKxiRfX71M6PXozB6nKTlseOFar
	 MGTtU2AmgHIycNPreTuzTrKLm42rh4NUTbYZhnpWzn1DWYnyedNFtL/69XHVl2qWML
	 T7Lhx5fs2/4feJsRhyeRv3kI7jyHdWpP0mf3FW6XLvAb8WEG3SxwmycAxPzbt422l1
	 AUHHrnEC2GzySEd42tWo+hqj0cTBzRHGFMjKXrxvX/famiDly+HIqNxOEzwNJjwjdn
	 7lp/Ebud+ezwD7SvX2DZ1TywTN7kkVxXPTf03/dkc4dYVIwwzrl8E+A6XN5V2TuS8I
	 YWCJ87WNU2cag==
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
Subject: Re: [PATCH RFC 30/83] pipe: leave a slot for each task that waits for space
Date: Sat, 19 Dec 2026 14:02:55 +0100
Message-ID: <20261219-haarscharf-senkrecht-teint-ce934183ceeb@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278566@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-30-363587629cf2@kernel.org> <sashiko-outbox-278566@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=319; i=brauner@kernel.org; h=from:subject:message-id; bh=hymNjuCuSymf1RQomUHXdXRIVMzE3x3El8ivujUGThs=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoCAvI6dUoAwPG5iJ70SlvcPA3msi4MQPqubr tgwY1J+bcCJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaAgAAKCRCOsFbVPuyx LRpvEACqybM4+4NW4BgLi9m68xeiINEDthFHeY/gs1q6N1aCYvMe0omg+npTX7YS3zSAnHDre8h HG4er/HPmgGA3vHd3no5W028uT0NuNa66eHN3ZLoxF0d4XKjfIqjTBWdB/MlPvxwHDVPkxl+aJf iQ9+mDYiD9g4JHgc2iVQ2pn6zCjZC0oa1BQfVPV8VVmaWzwQGrFKp1zhSIWnBvNtj+r+b1JfYnf Q8jWmPwV0r7wuPBjpsuisoJV4oVIOAJWR65JoJUukXbpC/cMUQ2zbVBYyHuDhLm8mRtFePvQoHO VrfB4h3ZRP6lC+lSK1gJE8KxY6vpI09FwX1N1uIUJS5ddLYy5IcwGn0A+hwi09VWj/MOQOJT/K3 rI87ha2wf2Q/qmtGYuBWhzZlVwpEhldldZJccK5XJIGGsb6XoM121jdpLkvQTIXxehv6TsjOkv1 H8URyG212k8Z/K89ndz1X7oy/dc2YXsYRWQRJR4cvOJSu45G6+Tn3ejERirnqQhhEFsMLZVJuPi gkIoJjbZYXBU0T45cESEQpmWG2OasytMhC2ZbO7HccdYZKzU+2TncE0s92QcfRksRxBshDkNxKg OM4fpgkDGvuhNQbrLW94cxkkFZZQ7S/gAkY/vuYKuoyanOQCvw0vrTJeUNPql02Mz35Q28n+VH0 HFrXcWKwGoA
 /RDA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:44:07PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can pipe_fill_slots() still exhaust all free slots and starve tasks in
> pipe->space_waiters?

Intentional. The waiters are still woken when there's space again and
get it if they're faster than the next reservation.
