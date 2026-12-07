Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653742;
	b=mpUu/cYxt2Xp+Z0mpDOCKghKrn1sQaIetTpdF8FuiqoIto4jjuLGcDjULJiq6ozG7JZv
	 y4+Mvb1FjDw72i5XYmpo3c0x1DmFdhioDjv5A0ZREcrk75avJGJZ1RtQ/skxlkXe9Qx3z
	 TX9g1qqB58lTodY/DsCiDqKiXfRH1LjHsbP7B6HkmieIz7TgDscAUxZuAU3a12cvtxav/
	 pv9asHHAV6nUXENJX8YdxjNH4ieAuHv6ouWlQbkC0/1i7yCrGTOyQj9uF5H3ZiZo0XZak
	 3sr4OSdke7hiYO7NH9EXXfA7WjbzawJqMpJmXOYiyYZEpeU5GS5HR6CXHebDbC6iEwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653742;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kkVDRxg6qOGUqxiR1yFHYHfMsTyFr19Jgj/+ZuC65oc=;
	b=Fk9JQ7xJTv0WHBdzcRfjwic1OBT9HeK5quRhAK84jPH/q3SII9sxQR0oeX4F+g3KOB57
	 iadYYAyVe0BhTxeDX3/Vu7E2S1XL463RxExJuIBGTNa8y9nG0cKAFxkbNrEW6qMe+eNgs
	 HzxMDl7uXHRHrnSiaFRPyWnCFaFInTWAjQVdhSlT5Dsd/FWHo7dfRzA5z8gzBf/U0UdwD
	 YaM80DCvhV8yRUVM5yk/kHIDPTN+ff4/lQnJEbGwqYabys/zmbVy4qraDefqI9uc4z34L
	 oWc12J2IgwgHKkFskIyjPlNwO4HLETZ+F+NozOzrxF6EwoP85rTQPTsv2Z1b3TGIMFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDb53DkP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C09E606A31D;
	Mon,  7 Dec 2026 14:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDb53DkP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58C461F00A13;
	Mon,  7 Dec 2026 14:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796653742;
	bh=kkVDRxg6qOGUqxiR1yFHYHfMsTyFr19Jgj/+ZuC65oc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=EDb53DkPGdOifSi2Xb5R2y4rG0NeZCBNQzaASqdrc6Wb1U/7x6pH81+hmoyFZK00x
	 oyOr5Lv/x/fduqlbslqNhBHWibEOPoQi+C810BzXemgfoX7S7sMfpmpTW+jO807ILo
	 D1RN0r7+j/6Gnk+imlUS9i9GkHdvtGYpzvnZJSlPom0ZT8K6Ov2hA2UpPaVGOLjeFN
	 xdiI0gqyeJeFxIDvP6rjh5UO3N92CLG+CnQT+DKx2mBEJBTrNcHQxZ8QH4T4OBisrB
	 8PXmKl9SXT5c3HM6tN/Bu/bpLE0jdSZOB7BPLJdD4XXN5Fm5RNKgpWM6JX0OvGmO1Z
	 qjCZhssItpwQw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Alexei
 Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>, John Fastabend
 <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Andrew Lunn
 <andrew+netdev@lunn.ch>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>, Maciej Fijalkowski
 <maciej.fijalkowski@intel.com>, Donald Hunter <donald.hunter@gmail.com>,
 Alexander Duyck <alexanderduyck@fb.com>, Saeed Mahameed
 <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>, Mark Bloch
 <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>, Shuah Khan
 <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 netdev@vger.kernel.org, bpf@vger.kernel.org, Simon Horman
 <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau
 <martin.lau@linux.dev>, Song Liu <song@kernel.org>, Yonghong Song
 <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei
 <dw@davidwei.uk>, Tao Cui <cuitao@kylinos.cn>,
 linux-kernel@vger.kernel.org, kernel-team@meta.com, "Mike Marciniszyn
 (Meta)" <mike.marciniszyn@gmail.com>, linux-rdma@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Subject: Re: [PATCH net-next v2 06/15] xsk: Deliver packets and return
 chunks explicitly
In-Reply-To: <CAJ8uoz3V+yzr9yGPmMc_g2zABnWzoRsb0bk2L-_b0n0Z41+8XQ@mail.gmail.com>
References: <20261204162723.755897-1-bjorn@kernel.org>
 <20261204162723.755897-7-bjorn@kernel.org>
 <CAJ8uoz3V+yzr9yGPmMc_g2zABnWzoRsb0bk2L-_b0n0Z41+8XQ@mail.gmail.com>
Date: Mon, 07 Dec 2026 15:28:58 +0100
Message-ID: <878q21xiz9.fsf@all.your.base.are.belong.to.us>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Magnus Karlsson <magnus.karlsson@gmail.com> writes:

> On Fri, 4 Dec 2026 at 17:30, Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> wro=
te:

>> diff --git a/include/uapi/linux/if_xdp.h b/include/uapi/linux/if_xdp.h
>> index 60f01759a1d4..a319e8d83a97 100644
>> --- a/include/uapi/linux/if_xdp.h
>> +++ b/include/uapi/linux/if_xdp.h
>> @@ -182,12 +185,20 @@ struct xdp_desc {
>>
>>  /* Flag indicating that the packet continues with the buffer pointed ou=
t by the
>>   * next frame in the ring. The end of the packet is signalled by settin=
g this
>> - * bit to zero. For single buffer packets, every descriptor has 'option=
s' set
>> - * to 0 and this maintains backward compatibility.
>> + * bit to zero. Single buffer packets never set it, and this maintains
>> + * backward compatibility.
>>   */
>>  #define XDP_PKT_CONTD (1 << 0)
>>
>>  /* TX packet carries valid metadata. */
>>  #define XDP_TX_METADATA (1 << 1)
>>
>> +/* Flag on an RX descriptor of an XDP_UMEM_EXPLICIT_RETURN UMEM: the
>> + * kernel is done with the UMEM chunk of the descriptor, and puts nothi=
ng
>> + * more in it. The chunk is userspace's again. An empty descriptor at t=
he
>> + * chunk carries only this flag, when the device let go of the chunk af=
ter
>> + * its last buffer.
>> + */
>> +#define XDP_RX_CHUNK_RETURNED (1 << 2)
>
> I like the names here now. Much clearer.
>
> One nit here is that I do not think we need to mention driver specific
> stuff in this file. It is fine to just say "An empty descriptor can
> carry only this flag", "It is possible to get a descriptor back
> without a packet (len =3D=3D 0) but with this flag set", or something like
> that. The reason why is not important to the user.

Good point! I'll fix that.

[...]

>> diff --git a/net/xdp/xsk_mp.c b/net/xdp/xsk_mp.c
>> index 0e33fd4d9fd5..f7db0d6f788a 100644
>> --- a/net/xdp/xsk_mp.c
>> +++ b/net/xdp/xsk_mp.c

>> @@ -39,9 +64,11 @@
>>  /* Chunks a refill tops up to with released ones */
>>  #define XSK_MP_RESERVE 32
>>
>> -/* &net_iov.mp_state: whether userspace or the kernel has the chunk */
>> +/* &net_iov.mp_state */
>>  enum {
>> +       /* Userspace has the chunk */
>>         XSK_MP_USER,
>> +       /* The kernel has it */
>>         XSK_MP_LENT,
>>  };
>
> I think it would be much clearer with XSK_MP_KERNEL instead of LENT.
> What do you think?

Indeed!

> A nit is that the comments could go into the patch that introduces
> this enum, patch 5 I believe.

ACK, will fix!

>> @@ -182,6 +221,104 @@ static u32 xsk_mp_take_released(struct xsk_mp *mp,=
 struct page_pool *pp,
>>         return n;
>>  }
>
> Really nice that you managed to get rid of the locking. Just cross my
> fingers that it will survive Sashiko :-).

Magnus, don't jinx it!!!


Thanks for taking a look!
Bj=C3=B6rn
