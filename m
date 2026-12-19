Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797685777;
	b=IqcsL9Db/mtelBJkv4f7L6jU+1ARW/NZy4LsE2VAoBlmDRDhBowTKcrCTh3WXA8cxTpS
	 roX7K+L94O2eycTt74UB+UkzLw4mdNdCGEfypE2yRhiO5gDf1O9m4SFihvMXjbNiQT/iQ
	 J2LuyoGuRls1R/UjYgu1t2pzn7a2XHZ7wkTPng5GqcafpQgRflMEhTca8WtzJMu5pQfSl
	 lYAMXCH6ZIJVqoKw7IlM53qMXqFfftyHtjfgkrn2C1VNnIV+dGRMpGwv8fcAwNvzPnoXo
	 l+k5e6dNLXjz2Fi7pOrvDeaqtrQm+JuMmyaAg7dk/RoPDWQvCiNNV/bkmJWzQJPvoYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797685777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=eTFQO4zwcCWmRhLqztn3ajPVzb6WtIvqJEC2jiTHQV0=;
	b=0ggHqw6/a9fmCRmjFNC+pgsrC4SFk+Mos8m4HS30P+bVK8nxicZ4IEspfvlpHdLNeyfh
	 MZ7ICOh/CSV+AqiTntIhbYjEOjLOay1R3fI+wgJ/y9FFysqayzwfmYSOHCDL8FQToKI0Z
	 e5kRSBL1xFIWsAYrdIYEIK1ZAeeYtTOcRCsK64smBAvtsOFCrk/TgO/TxGAOe+2rrOGAm
	 VCUnbisam3pHSeBDBAXsZn4oJKCBfIojpxWXJ/zfsjgR8Zoh+/znzf2bd66iCgRxHZv5x
	 iA+7g29xKPClVnWgHJr++B5Rqcx5efMdT83LI9ermUwqUYcR/BGTjSb0XYsPmsqkCXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5XEK3yS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08F3B606A32F;
	Sat, 19 Dec 2026 13:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P5XEK3yS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47D931F000D9;
	Sat, 19 Dec 2026 13:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797685776;
	bh=eTFQO4zwcCWmRhLqztn3ajPVzb6WtIvqJEC2jiTHQV0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P5XEK3yS6RbzbVpT9E1iOy+E528GiHtKPsEwYe1vWEDU9P+vhtNUqALAepUJEIlED
	 Y2p+RCPpX8ZJbTPfbPlMMOGXZmyQBioQ/VYDMB+Qy8HQFGD1E8WQz1err3TCAB4rwL
	 ZWo5zPZQq5KKNykZaMfJin7sj+GtgZ32nu4RT9tx13RWuY930jF4xG/AlyT11iWqTm
	 q03oPzXPtF6vIIFdzNM2H7fnQu9RI0rvPsMOvj4oAreeTHOAKhM/+Um+CRBGPDNpJ0
	 jCkg+KET8Haf/n5LdoZuTNhUPLA26BkpBbxslZxodbUExbvF/Bq2a+4E53Gca4b+PH
	 QEI9wYyI/T7dA==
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
Subject: Re: [PATCH RFC 59/83] splice: don't grow iter_file_splice_write()'s vector
Date: Sat, 19 Dec 2026 14:09:26 +0100
Message-ID: <20261219-tonstudio-vorhaben-anfahren-df18349b4360@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-278592@kernel.org>
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org> <20261218-work-pipe-mutex-legible-spinlock-v1-59-363587629cf2@kernel.org> <sashiko-outbox-278592@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=895; i=brauner@kernel.org; h=from:subject:message-id; bh=eTFQO4zwcCWmRhLqztn3ajPVzb6WtIvqJEC2jiTHQV0=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJoIHydRaIMHQDz3RjESzqrdEgk/PkshJCg66e 0kw8yQ0EqaJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayaCBwAKCRCOsFbVPuyx LZekD/9wTIpA08ajBxVjbmymrHeLJiXgRu3tYuRxFxDSPkPX3RsTwPgvz1fbzzZvstNnEhIx/ik BDD5OOoH2s9bRKcNY3C5kGRImhOUE9nvubI1zuK7igFSh1LM3gdPlH91eDUOKqTv10UGBm5q4fA FAdjyXqF5ySCUSgjSIl30xdMK1QkS2yhzLq05rH5dd6vVZf7hzlqlnavTT36ihA1bt4EU0J5Rju 0aszbVWcrC3oT4XZ2680tUfk0yjs0W30VDzT/LUqxAOQW2tvMfwHs6uKweNAhEUy7K+obbcIAHv U/Vkmko/+Qaw5BwtnDTb17UH3YYzK35Fjfa4U2XmTYKMFhkmLal7PD+Gh9z6TZVRNkNBwYLx84o 8OmUi9hlPUS89ZfmEULEOLEG2neywvd3h0UZ+FNANO9fWuLjdG8KOxw8uwC5E1duI6fhcJFe659 GSl4Pvtcc+DSO+qLqD1TYNbh6TBJr1aymV8LceIW24TaA9j/hmCUFKazyu8ZGx7jB1galulyu2v a/8YJ7xJsy8DKHegERIybqsaX+S5x2XAiIkZsyVWpqo1UJ2AMI8gScwN2BDg5IdA5y3Gqh3Zow0 hsfOdYe8ZuTfs6ClojTN/rjs+2xA8GfktsYZK7KDwKFnG4MRANbnE0xv2SGyTL2MCZR7U11kVWJ vqXKCvPGNcn
 jsJQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 07:55:47PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does reading pipe->ring_size here defeat the stack fast path for private
> pipes?

Right, I'll use max_usage for the private pipe.

> [Severity: Low]
> Can this lockless READ_ONCE(pipe->ring_size) race with pipe_resize_ring()?

Yes, I'll make the store a WRITE_ONCE().

> [Severity: Medium]
> Won't capping nbufs to PIPE_HOLD_BUFS multiply O_SYNC flushes and serialize
> O_DIRECT writes on pipes larger than 1 MiB?

Yes, that's intended. Pipes that big need CAP_SYS_RESOURCE or a raised
pipe-max-size.

> [Severity: Medium]
> Can splitting a splice across multiple write_iter() calls regress O_DIRECT
> and kernfs/sysctl targets?

splice() never promised a single ->write_iter() call. And this only
happens with pipes bigger than 1MB or if the pipe grows during the
splice.
