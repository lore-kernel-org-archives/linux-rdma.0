Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727126;
	b=uYjjGBKJzvtUO1UfDHLoA8Mo8mXP+StMvtwzA2uljVIX5c8NbWVl5LDkbsY3+QHaAjOM
	 WUq2F14b1qhqvI+aMZcZNRxlYn14wGpgYXhKgXazN3oonuSwhUB8D/VHhk81dKD/gLA7s
	 SXQ6AcWq+SJ3GitlubhWLi8BuUGhKUCs4a5vbJsAgcM1KBk+A7k6w8xxHuAfqFTrskxTB
	 N1B/v3ZJLtpdLtFbDZ0HFOz/x6F8H2CVCX7TxX47k5ffiEUn06NcJro3UCEw2L6zZiblK
	 6qxfMsJ085xXVbJe1so18iLEiEZq8Lulr/ymh+JNJ9680VwFm/bSTcy4+GpHAV6iCSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XTNiqvPRbBmCfL2Gw3kYQDAHIhRC80ttv5cbzSa19Ho=;
	b=Bo8+phmv0Y9Nt4LjrbYSUkfMdJ2eWKPNKVNS1I/e+ikaavKjWsGvdJvsCWHQkYTJGuiJ
	 r8XwZKAPsaVrCmL+x1Nny3TmMm0kF+B5WxmGmOA6cTJuO4QsNDj+ALBp0nMVrD00hZFfM
	 aJpfh5aQv5E/ThfZYLERppcDW2ZxquoRza/4BkJIyomLytKn/Ygx8azuHYvFa/wjZp/Bl
	 U+dxXI7k7eguJPDrNOCdem+lVCegcojaGPR8EkY8PHLJZNZ3bydTfeUpyXZT22ZyucNui
	 +R3BwcrFrEH7neiG8wqW72UmEGy9tJTkMrxGKRhunJsyyRR1mzR7Lg6dLbWrt3CsBEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omiphaIM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5956A606A31D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 10:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5956A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omiphaIM
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a3dd785f65so457461f8f.0
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 02:52:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727125; cv=none;
        d=google.com; s=arc-20260327;
        b=iD7M4PjPULHHUrTyU/hJszpWGzThHBCHHpOI4nJa+iyTEvQLCRMvZmKd5Cpkqzn+B5
         NLGMuMctEqtEsTTfIlK0m6i/E96Ol2Z716biKryQRG6czzJYRSok26Z/+XxrKs+iRxg+
         cevOjKEFrppaCvlxd2iWoQesdRkte4nctJQqadmJBtgPxxMO1qBA/W8fOO+BM0yygNEj
         ItvEUhJGmazdJhoyzauLw2ioD0MAAmeRQr93Q5UAE5fJdhBs5akt7EG4S95b7HLaClvj
         9hbTrNvDUtJDK15j8pJKiErGsw6aU7tCmtx0ziYO+IQNEJvhLvZ3lZgMvMDDH7Xcr8mF
         XTog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=XTNiqvPRbBmCfL2Gw3kYQDAHIhRC80ttv5cbzSa19Ho=;
        fh=SGpArZZlbzCmmtzRz2MFEnp45ddg5GOGXU0iUEs/jKs=;
        b=mUKUs5G+CL52n/3BBgRxTb59qjdJOaHjjcNhDj+7uNmAU3OSM065OaGCVglHmTiZ1Q
         16SiHeWRVcBvxox4EOxo0ONrt77pfeObmXOLZ1X+gVKd5gdftT55ydzcVfYZ8oslHgZM
         bsqlBTAmaSbKBkm8CBzvKAusjcwQGMUKkJb5HHBOqK0/vnRHjrZub5yR1gN31JknBEne
         aiP4JJpa13+xOgeHSjF7hawP4qKG4fx0WvxguIGy0o6BL+o2GlsdQJGNbuw7n2zSz1fe
         dUl/FGUx3R32IQI5CxGxRj8pGhgj3pylKqQEFBpFwc8grLnC4NDVMwHmaRfs071hl2id
         xkHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727125; x=1797331925; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XTNiqvPRbBmCfL2Gw3kYQDAHIhRC80ttv5cbzSa19Ho=;
        b=omiphaIMuFh8tJLaucEYM9VMpUEJYiixcm77UvfVgRnyMl0Ndp6NU/SfoEoB2nO8pJ
         668LgEI6sZKpJrbbUo4XSSgtc8BesIQ6/adsYONSEwQzp2ZzgZAAWe/rPpQt7cEkBAwK
         Ihpn2ef5Feus9ZVLSqjbU+gN+PlwGThkAuje+qwyt05HFkR3frjBh4kBhGOaGXp/z9GZ
         dOaBiL1xgW9AiJ9sf2qP5LgEzG03bon1f1PUJkvIb0ygFA5rjSqtT9f+LCLYZt5n49Vg
         ZkQSEPYZw3hw6kdgQ6uSBF8EuxSVXXzj6L5o1co7WDVU45GmcphIpZ3fEdUTiWjNuf+8
         xWtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727125; x=1797331925;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XTNiqvPRbBmCfL2Gw3kYQDAHIhRC80ttv5cbzSa19Ho=;
        b=vPwD8uT56WfaNDNWwYpgzx3HuFWVo9zSxdZM518UZvUaizOgtcCW+M5FI4uvX4+tDy
         Yqj467oXevGJ9+/29dQq6fCxykklTmD8QAfFn9ESHVic4jdaj6fE1UsZdXcvAap851LF
         LUXI/lmU3Z78hL2jNFRHnD+A9zfvhvGwJZSe83qEBsoCRL81fWP+cy1qMNIUtlQ2oIHq
         bdVhWsY02dFbaVuSTgbXnWgNh3eppJOIYvdB/YpVkYjRefYdVTvlN4Jo5+0fPW7AepP1
         gfs/kHNSiqVoyL2mZS4nab/OcD4B6uhgGlo63BiQCW9bMCy7OX6TvUmH/+vk/gljpbLJ
         sDxw==
X-Gm-Message-State: AB4q+uEI53hA15vV2g59d4/c/245OoHNde+KC1HjswPckKcmUhJhgUJu
	W67MXow0pXvk2Tr+glebTbv4PD3hWfR/O9EewLxLRO0r6A0UIZyNLgQBrfiE2xfAl+1f8N8/CNk
	diRXjeW6QUq8w9XjkJpzGSyHKhlPdJ+d9HBDA
X-Gm-Gg: AZFdTZfo+Hl08rPK920mPWCBiTEjUUPwjNXVgsCvv5OdY4zStgaZIjnm42XHEkoJ7XM
	PV9uXsAhog8/ZoBDcyImfId4ffi2880ZLbj2QxRjRFHbpF50Nk+ij1gZMGUKcGq1svy3nVOfQMK
	RkFvdleaalkqJdpu9pRlyWbwaWh+KrQP6Af75Z26LwEf86N7gLKDxY71wiclv0A9/eTifP9ORxl
	dU2Hc4dxMz6953MpzjQaYg2tKSAjtbElZLAal8flbXjA6yZEtlyOw63miCcr8OQgr9tJhvUFYs6
	ZZmOwHrQl1KBNFBZBXBd/36pcAHUc9T1mSeXcApp6UC+5LG9u37m+V37zc89MTc4s6P4N/VGXLu
	pssZmrn/XdmHFYRn+lB26qG6m8cu6CVIltn9VqSdYvjsFUDUU292GBZRYbGia4C8kVGc9SR8ejB
	DTr/f+Q0jaIXKQewNN3MQ=
X-Received: by 2002:a5d:588c:0:b0:48e:6675:3a77 with SMTP id
 ffacd0b85a97d-4d42cec512bmr23211598f8f.3.1796727124434; Tue, 08 Dec 2026
 02:52:04 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?67CV7IOB7ZiE?= <z2ad0nam@gmail.com>
Date: Tue, 8 Dec 2026 19:51:52 +0900
X-Gm-Features: Aa3M54oLFDP3tMmIjtC-MbElzfRDnqdzft7HLUZ6v6082023z-i8VlpcVSezsdY
Message-ID: <CAJ3pJaXDzGoEMJ_0YTjzo42Ka3vMrjU4Bzavcg8no4=HUi-FhQ@mail.gmail.com>
Subject: [PATCH rdma-rc] RDMA/ipoib: Check that a new child's parent is an
 IPoIB device
To: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>
Cc: linux-rdma@vger.kernel.org
Content-Type: multipart/mixed; boundary="00000000000002c2ae06621d22a7"

--00000000000002c2ae06621d22a7
Content-Type: text/plain; charset="UTF-8"

Hi Jason, Leon,

The patch is attached as a plain git format-patch file, because I am
sending from Gmail web, which turns tabs into spaces and would break it
inline. It applies with git am on mainline 36727e33dc6a and on rdma
for-rc; the changelog is copied below for quoting.

ipoib_new_child_link() only checks that the IFLA_LINK device has type
ARPHRD_INFINIBAND before it treats the device's private data as struct
ipoib_dev_priv. The type alone does not identify an IPoIB device: a TUN
device can be given any link type with TUNSETLINK, and a bonding master
takes the type of its slaves.

An unprivileged user can create a TUN device in a new user and network
namespace, set its type to ARPHRD_INFINIBAND and request an "ipoib" link
on top of it; rtnetlink loads ib_ipoib on demand for that. ipoib_priv()
then returns a pointer read from the TUN device's private data, and the
ca and port fields behind it are passed to ipoib_intf_init(). On
mainline at commit 36727e33dc6a ("myri10ge: fix arm64 build error"),
with KASAN and run as uid 1000, this ends in a general protection fault
in rdma_init_netdev():

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000019: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x00000000000000c8-0x00000000000000cf]
  CPU: 1 UID: 1000 PID: 105 Comm: python3 Not tainted
  RIP: 0010:rdma_init_netdev+0xa2/0x140
  Call Trace:
   ipoib_intf_init+0xa8/0xe70
   ipoib_new_child_link+0x265/0x4f0
   rtnl_newlink+0x1194/0x1f30
   rtnetlink_rcv_msg+0x732/0x9e0
   netlink_rcv_skb+0x11d/0x350
   netlink_unicast+0x68f/0x940
   netlink_sendmsg+0x815/0xf50
   __sys_sendto+0x33a/0x390

Also require the parent to use the IPoIB rtnl_link_ops. ipoib_add_port()
sets them on every IPoIB parent before registering it, and child
interfaces have them as well, so the IPOIB_FLAG_SUBINTERFACE check that
follows still sees child devices. With this change the request above
fails with -ENODEV.

The problem was found, and this patch and its description were written,
with the help of an AI coding assistant (Claude, claude-opus-5-5). It
was tested in QEMU (x86_64, KASAN, CONFIG_INFINIBAND_IPOIB=y, no
InfiniBand hardware) with a reproducer that runs as an unprivileged
user: without the patch it triggers the Oops above, with the patch the
request fails with -ENODEV and RTNL stays usable. Creating a child on a
real IPoIB parent was not tested.

Fixes: 9baa0b036410 ("IB/ipoib: Add rtnl_link_ops support")
Cc: stable@vger.kernel.org
Signed-off-by: TODO-OWNER: review the patch, then replace this line
with your own Signed-off-by

The reproducer is a short Python script. I have not posted it here; I
can send it to the maintainers privately on request.

Refusing ARPHRD_INFINIBAND in TUNSETLINK, as was done for the IEEE
802.15.4, 6LoWPAN and MCTP types, would also stop this particular
reproducer. I went with the IPoIB side because the parent check also
covers devices that get the type some other way, such as a bonding
master.

Thanks,

Sanghyun Park

--00000000000002c2ae06621d22a7
Content-Type: application/octet-stream; 
	name="0001-RDMA-ipoib-Check-that-a-new-child-s-parent-is-an-IPo.patch"
Content-Disposition: attachment; 
	filename="0001-RDMA-ipoib-Check-that-a-new-child-s-parent-is-an-IPo.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_mxekwjta0>
X-Attachment-Id: f_mxekwjta0

RnJvbSAzZWMyMmZkZDFmMWE1MTZiNjRiMWJiMjMwOGVlNjEzZGRlZmZhMmU4IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBTYW5naHl1biBQYXJrIDx6MmFkMG5hbUBnbWFpbC5jb20+CkRh
dGU6IFR1ZSwgOCBEZWMgMjAyNiAxNzowMDowMCArMDkwMApTdWJqZWN0OiBbUEFUQ0ggcmRtYS1y
Y10gUkRNQS9pcG9pYjogQ2hlY2sgdGhhdCBhIG5ldyBjaGlsZCdzIHBhcmVudCBpcyBhbgogSVBv
SUIgZGV2aWNlCgppcG9pYl9uZXdfY2hpbGRfbGluaygpIG9ubHkgY2hlY2tzIHRoYXQgdGhlIElG
TEFfTElOSyBkZXZpY2UgaGFzIHR5cGUKQVJQSFJEX0lORklOSUJBTkQgYmVmb3JlIGl0IHRyZWF0
cyB0aGUgZGV2aWNlJ3MgcHJpdmF0ZSBkYXRhIGFzIHN0cnVjdAppcG9pYl9kZXZfcHJpdi4gVGhl
IHR5cGUgYWxvbmUgZG9lcyBub3QgaWRlbnRpZnkgYW4gSVBvSUIgZGV2aWNlOiBhIFRVTgpkZXZp
Y2UgY2FuIGJlIGdpdmVuIGFueSBsaW5rIHR5cGUgd2l0aCBUVU5TRVRMSU5LLCBhbmQgYSBib25k
aW5nIG1hc3Rlcgp0YWtlcyB0aGUgdHlwZSBvZiBpdHMgc2xhdmVzLgoKQW4gdW5wcml2aWxlZ2Vk
IHVzZXIgY2FuIGNyZWF0ZSBhIFRVTiBkZXZpY2UgaW4gYSBuZXcgdXNlciBhbmQgbmV0d29yawpu
YW1lc3BhY2UsIHNldCBpdHMgdHlwZSB0byBBUlBIUkRfSU5GSU5JQkFORCBhbmQgcmVxdWVzdCBh
biAiaXBvaWIiIGxpbmsKb24gdG9wIG9mIGl0OyBydG5ldGxpbmsgbG9hZHMgaWJfaXBvaWIgb24g
ZGVtYW5kIGZvciB0aGF0LiBpcG9pYl9wcml2KCkKdGhlbiByZXR1cm5zIGEgcG9pbnRlciByZWFk
IGZyb20gdGhlIFRVTiBkZXZpY2UncyBwcml2YXRlIGRhdGEsIGFuZCB0aGUKY2EgYW5kIHBvcnQg
ZmllbGRzIGJlaGluZCBpdCBhcmUgcGFzc2VkIHRvIGlwb2liX2ludGZfaW5pdCgpLiBPbgptYWlu
bGluZSBhdCBjb21taXQgMzY3MjdlMzNkYzZhICgibXlyaTEwZ2U6IGZpeCBhcm02NCBidWlsZCBl
cnJvciIpLAp3aXRoIEtBU0FOIGFuZCBydW4gYXMgdWlkIDEwMDAsIHRoaXMgZW5kcyBpbiBhIGdl
bmVyYWwgcHJvdGVjdGlvbiBmYXVsdAppbiByZG1hX2luaXRfbmV0ZGV2KCk6CgogIE9vcHM6IGdl
bmVyYWwgcHJvdGVjdGlvbiBmYXVsdCwgcHJvYmFibHkgZm9yIG5vbi1jYW5vbmljYWwgYWRkcmVz
cwogIDB4ZGZmZmZjMDAwMDAwMDAxOTogMDAwMCBbIzFdIFNNUCBLQVNBTiBOT1BUSQogIEtBU0FO
OiBudWxsLXB0ci1kZXJlZiBpbiByYW5nZSBbMHgwMDAwMDAwMDAwMDAwMGM4LTB4MDAwMDAwMDAw
MDAwMDBjZl0KICBDUFU6IDEgVUlEOiAxMDAwIFBJRDogMTA1IENvbW06IHB5dGhvbjMgTm90IHRh
aW50ZWQKICBSSVA6IDAwMTA6cmRtYV9pbml0X25ldGRldisweGEyLzB4MTQwCiAgQ2FsbCBUcmFj
ZToKICAgaXBvaWJfaW50Zl9pbml0KzB4YTgvMHhlNzAKICAgaXBvaWJfbmV3X2NoaWxkX2xpbmsr
MHgyNjUvMHg0ZjAKICAgcnRubF9uZXdsaW5rKzB4MTE5NC8weDFmMzAKICAgcnRuZXRsaW5rX3Jj
dl9tc2crMHg3MzIvMHg5ZTAKICAgbmV0bGlua19yY3Zfc2tiKzB4MTFkLzB4MzUwCiAgIG5ldGxp
bmtfdW5pY2FzdCsweDY4Zi8weDk0MAogICBuZXRsaW5rX3NlbmRtc2crMHg4MTUvMHhmNTAKICAg
X19zeXNfc2VuZHRvKzB4MzNhLzB4MzkwCgpBbHNvIHJlcXVpcmUgdGhlIHBhcmVudCB0byB1c2Ug
dGhlIElQb0lCIHJ0bmxfbGlua19vcHMuIGlwb2liX2FkZF9wb3J0KCkKc2V0cyB0aGVtIG9uIGV2
ZXJ5IElQb0lCIHBhcmVudCBiZWZvcmUgcmVnaXN0ZXJpbmcgaXQsIGFuZCBjaGlsZAppbnRlcmZh
Y2VzIGhhdmUgdGhlbSBhcyB3ZWxsLCBzbyB0aGUgSVBPSUJfRkxBR19TVUJJTlRFUkZBQ0UgY2hl
Y2sgdGhhdApmb2xsb3dzIHN0aWxsIHNlZXMgY2hpbGQgZGV2aWNlcy4gV2l0aCB0aGlzIGNoYW5n
ZSB0aGUgcmVxdWVzdCBhYm92ZQpmYWlscyB3aXRoIC1FTk9ERVYuCgpUaGUgcHJvYmxlbSB3YXMg
Zm91bmQsIGFuZCB0aGlzIHBhdGNoIGFuZCBpdHMgZGVzY3JpcHRpb24gd2VyZSB3cml0dGVuLAp3
aXRoIHRoZSBoZWxwIG9mIGFuIEFJIGNvZGluZyBhc3Npc3RhbnQgKENsYXVkZSwgY2xhdWRlLW9w
dXMtNS01KS4gSXQKd2FzIHRlc3RlZCBpbiBRRU1VICh4ODZfNjQsIEtBU0FOLCBDT05GSUdfSU5G
SU5JQkFORF9JUE9JQj15LCBubwpJbmZpbmlCYW5kIGhhcmR3YXJlKSB3aXRoIGEgcmVwcm9kdWNl
ciB0aGF0IHJ1bnMgYXMgYW4gdW5wcml2aWxlZ2VkCnVzZXI6IHdpdGhvdXQgdGhlIHBhdGNoIGl0
IHRyaWdnZXJzIHRoZSBPb3BzIGFib3ZlLCB3aXRoIHRoZSBwYXRjaCB0aGUKcmVxdWVzdCBmYWls
cyB3aXRoIC1FTk9ERVYgYW5kIFJUTkwgc3RheXMgdXNhYmxlLiBDcmVhdGluZyBhIGNoaWxkIG9u
IGEKcmVhbCBJUG9JQiBwYXJlbnQgd2FzIG5vdCB0ZXN0ZWQuCgpGaXhlczogOWJhYTBiMDM2NDEw
ICgiSUIvaXBvaWI6IEFkZCBydG5sX2xpbmtfb3BzIHN1cHBvcnQiKQpDYzogc3RhYmxlQHZnZXIu
a2VybmVsLm9yZwpTaWduZWQtb2ZmLWJ5OiBTYW5naHl1biBQYXJrICwgejJhZDBuYW1AZ21haWwu
Y29tIAotLS0KCk5vdGVzOgogICAgVGhlIHJlcHJvZHVjZXIgaXMgYSBzaG9ydCBQeXRob24gc2Ny
aXB0LiBJIGhhdmUgbm90IHBvc3RlZCBpdCBoZXJlOyBJCiAgICBjYW4gc2VuZCBpdCB0byB0aGUg
bWFpbnRhaW5lcnMgcHJpdmF0ZWx5IG9uIHJlcXVlc3QuCiAgICAKICAgIFJlZnVzaW5nIEFSUEhS
RF9JTkZJTklCQU5EIGluIFRVTlNFVExJTkssIGFzIHdhcyBkb25lIGZvciB0aGUgSUVFRQogICAg
ODAyLjE1LjQsIDZMb1dQQU4gYW5kIE1DVFAgdHlwZXMsIHdvdWxkIGFsc28gc3RvcCB0aGlzIHBh
cnRpY3VsYXIKICAgIHJlcHJvZHVjZXIuIEkgd2VudCB3aXRoIHRoZSBJUG9JQiBzaWRlIGJlY2F1
c2UgdGhlIHBhcmVudCBjaGVjayBhbHNvCiAgICBjb3ZlcnMgZGV2aWNlcyB0aGF0IGdldCB0aGUg
dHlwZSBzb21lIG90aGVyIHdheSwgc3VjaCBhcyBhIGJvbmRpbmcKICAgIG1hc3Rlci4KCiBkcml2
ZXJzL2luZmluaWJhbmQvdWxwL2lwb2liL2lwb2liX25ldGxpbmsuYyB8IDMgKystCiAxIGZpbGUg
Y2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvZHJp
dmVycy9pbmZpbmliYW5kL3VscC9pcG9pYi9pcG9pYl9uZXRsaW5rLmMgYi9kcml2ZXJzL2luZmlu
aWJhbmQvdWxwL2lwb2liL2lwb2liX25ldGxpbmsuYwppbmRleCA1M2RiN2M4MTkxZTMuLmJhNTM4
NDViMmMxNSAxMDA2NDQKLS0tIGEvZHJpdmVycy9pbmZpbmliYW5kL3VscC9pcG9pYi9pcG9pYl9u
ZXRsaW5rLmMKKysrIGIvZHJpdmVycy9pbmZpbmliYW5kL3VscC9pcG9pYi9pcG9pYl9uZXRsaW5r
LmMKQEAgLTExMyw3ICsxMTMsOCBAQCBzdGF0aWMgaW50IGlwb2liX25ld19jaGlsZF9saW5rKHN0
cnVjdCBuZXRfZGV2aWNlICpkZXYsCiAJCXJldHVybiAtRUlOVkFMOwogCiAJcGRldiA9IF9fZGV2
X2dldF9ieV9pbmRleChsaW5rX25ldCwgbmxhX2dldF91MzIodGJbSUZMQV9MSU5LXSkpOwotCWlm
ICghcGRldiB8fCBwZGV2LT50eXBlICE9IEFSUEhSRF9JTkZJTklCQU5EKQorCWlmICghcGRldiB8
fCBwZGV2LT50eXBlICE9IEFSUEhSRF9JTkZJTklCQU5EIHx8CisJICAgIHBkZXYtPnJ0bmxfbGlu
a19vcHMgIT0gaXBvaWJfZ2V0X2xpbmtfb3BzKCkpCiAJCXJldHVybiAtRU5PREVWOwogCiAJcHBy
aXYgPSBpcG9pYl9wcml2KHBkZXYpOwoKYmFzZS1jb21taXQ6IDM2NzI3ZTMzZGM2YTc2NTVkNTIz
NzBhZmIyMjY5NmEwYjQxOGQ3MGMKLS0gCjIuNDcuMwoK
--00000000000002c2ae06621d22a7--
