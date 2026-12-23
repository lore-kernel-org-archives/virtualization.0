Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052752;
	b=YqxhSmybczE+El1J77Li8T2O/mA0UaGd0gxwQN0FffD6GTBTOwfP9fzwjkZfWaDZHfKu
	 MMZ2nV+beHR8+ci2nK02aCC+pX3Cgw06nFLkhEH9bkr63JpZD06+/i8wHdy4qzeultkO3
	 flOrqEeznVy1due6EF/pJCSxdLN4Zt/sRhEdHuagoeUY6CPBvcYs5EXZFuoSCKjXbz7Ou
	 b2B0629bRjAGQZ3Rs5WXpKKURUiIsUsDzTcCaKGzNG+5mhO8ChSE7X3U97q2fcbtdIqga
	 SdwyvS5C56c0jTlnfc+WrZPHBLU8r2A/EJ1LRcekuUIP+KfzkMGSD2Wuirzoo0eGWwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
	b=zM3jQySQSdqv/TrFMIcItpWHeEYCYcxI49w+eJ2wP6/W4SI3V4LWQTsJQD9rLZGyUuzp
	 q0PlbWvAhhcep2ofhHT+GDJh1rI9C4/A2xT7Vz5bCPdQ0pm34xCMtGUWb0EQImydCXWkL
	 Fu0ieStNj79LEnwHSJ+xbcvExUyXSyw/DSe9sl4BUk4f/U172QBnGknLs5UCXpDETWnyq
	 neXJNw4xyNvNFojZv6VeEPcWKTN7KsEWzlV1Q+30JaDiWxuVtb50YBsxr/diSiv+uvo7O
	 jybf7nJqAKu0dzma1paSLn06ANyYmHHdIJyDPh8qdDKJ+c36CG5tsPeTd3SYwIu8ZSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asu.edu;
	spf=pass smtp.mailfrom=asu.edu;
	dkim=pass header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=LzZnbgJn;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6111606A339
	for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 19:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6111606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=asu.edu header.i=@asu.edu header.a=rsa-sha256 header.s=google header.b=LzZnbgJn
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so2079745c88.1
        for <virtualization@lists.linux.dev>; Wed, 23 Dec 2026 11:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=asu.edu; s=google; t=1798052751; x=1798657551; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
        b=LzZnbgJneyrN1PDez6RrKiU/NFecw/PyICk4hnTdBuyELaFefx2J6OoOQjDDYpBDak
         bJG1T0gGfhEk4jZUIOGtm6nnb7kUQO74fBR+3ZBkJaAVdcGRtHaPTeg0bpsutI5NTOaB
         UknW4gdH+BDPkNtV9YCJq+P26+ioY2V6UUNFo+GrN5MiTT4sF8AC6hAfdcgJrHd7tE+6
         HVUIlHgPWGMjJYuAKehNwqJwysq+H9xOTulu5f8m4zan7TIE+29+HiSsemXhKxGrHZjj
         MaI0O3kk3xtQxFjaOrbReEYNXBuXeluruXdPEQtqmZpOV2OYVZL7ngSn+E0/ix39rzPe
         mA9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052751; x=1798657551;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouw/iUATfdsafEuwUbo23+ECBG/bHhY6CarT6AOqX0M=;
        b=sVPIfZnFpGdTrjekMQQSebIb/K9Qcy7o6+IDr+5IsqWlEXLXA31XzpqlVqk/Op8ROR
         mRnqYUrz2iV0DAL+Fh3uwCJDuV2f5+izBiMslWxsXnPvCOSnX++2Jj+S9qsKtpqhcy2L
         8Nt0TK8fPmayDK6UjV8CoyLrLnkZz/oJUNv9RR5Argx+T7pTI/hZnLGEA+RVV1YkDQkA
         JTBi8WMT56XRi/w10yYDk/YpD6gZppw2kZZdadDVLJH9/EDRAph2JwNHMkEi0W10VdbL
         cTKwOuEksykBDmgqJ+FkujD6wSxHDsk7Uf4GnSzkkt7E4C6U1dNfXKNcyv/w3dhomHPV
         O5ww==
X-Forwarded-Encrypted: i=1; AL+hErF1nz9JpJPydq3QPpuQJqRRUAN9/NwWdobnW+cyCGK8MwSbsNMyeVLD/A/Smtyn70WBDd2tA77DhJLXdFr3YQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHFHB8XBGhGoIfiwoieoVq8Wy2EjydItXbwHnFeswdjRsUrTqaV
	fFiUk2XIEKZQX7G3qr6aV+NPSlmLdvY3mQQ8nb8xntEEIFUR1cKDmcDk4qyLVtBC1lo6q1dR9hv
	Qu/liGg==
X-Gm-Gg: AZFdTZfCN6KzY8JsB80eU5uLCtWkILpuxYffOu5yCOFJrg1VGUWdYgI7yIV2DqjtQ2d
	Ab0XGrSRMJvdFgtc2MIeoZiP5FDojv551nbv+OVimdaYjrYk1wH4BpP1o1J01z2J6r/eqLmhjgU
	YCZt4RsgqvSswgDK5tTZA/wXNI9W/4XLHUZCqMO+lKHI/xqFE2ZiwoeyOopGiGBV5wmMCiAqVEL
	4eTgb7+IICIhpuh/kBhBJhA6ABqcfFoyuDjFHWJiCo9KKLI0/zxOTXfO8PKyLrhSiYytLGpOjpV
	nLD/xj3qtDr0Y6kjHYdek1pBv64mSjzR06qQcqwFOaX9kFxw2Ph+NgjyLXf2/zAz42J+ZmX75ZI
	Rs7fWxcW6LfwI3Q/Mytw0QwCt515JJBC7UV9OUEoZrm2VVvdVBAvtj+6Hq9HLdFAC//+1IiMglU
	nMXAW3Ix8Tv80QiNVu6wbAH4de44FDv2d3DaTQXV46/9p7PVaY+zn6dh5HT5N6O1sBmXRDVAuGa
	xSLVpLyywO1KsEQ2grceZg3e8lSWBHrWyAGyhyHv9a4oDGm963PTFHWippNo4g69AuoDGa1BMNS
	Nmc50vM1yGTlOBUp/z2ExctzfD1lGTjkZDRfBLVmqnA2Hc9VDYLKaa9v1+Mrfw40Q1abb9h4MY6
	lgr3iRmLJWTc=
X-Received: by 2002:a05:7022:787:b0:1c6:a641:1b77 with SMTP id a92af1059eb24-1c9b8c29458mr8232846c88.25.1798052750613;
        Wed, 23 Dec 2026 11:05:50 -0800 (PST)
Received: from p1.. (129-219-8-28.nat.asu.edu. [129.219.8.28])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm33549349c88.2.2026.12.23.11.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:05:50 -0800 (PST)
From: Xiang Mei <xmei5@asu.edu>
To: "Michael S . Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>
Cc: netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	co+f9eeccae9ffdde11@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	stable@vger.kernel.org
Subject: [PATCH net] net: virtio: fix out-of-bounds read in virtio_net_hdr_tnl_to_skb()
Date: Wed, 23 Dec 2026 12:05:48 -0700
Message-ID: <20261223190548.3010183-1-xmei5@asu.edu>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

inner_nh is never bounded against the frame directly.  It is bounded
through inner_th, which it must not exceed, and inner_th is csum_start,
which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
skb_headlen().

That chain breaks because the two ends read csum_start in different byte
orders: here with the caller's @little_endian, but the parsing below is
called with a hard-coded little_endian = true.  On a big-endian tun
device the two differ, nothing constrains inner_nh, and

	iphdr = (struct iphdr *)(skb->data + inner_nh);

reads up to ~64K past skb->data.

The tunnel offsets beside csum_start in the same header are __le16, and
the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
virtio device cannot negotiate them in the first place.  Little endian is
the only consistent reading here.

  BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
  Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
  CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
  Call Trace:
   dump_stack_lvl (lib/dump_stack.c:94)
   print_report (mm/kasan/report.c:378)
   kasan_report (mm/kasan/report.c:595)
   virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
   tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
   tun_chr_write_iter (drivers/net/tun.c:2143)
   vfs_write (fs/read_write.c:667)
   ksys_write (fs/read_write.c:719)
   do_syscall_64 (arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  The buggy address is located 7872 bytes to the right of
   allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)

Cc: stable@vger.kernel.org
Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
Reported-by: co+f9eeccae9ffdde11@bugs.sh
Signed-off-by: Xiang Mei <xmei5@asu.edu>
---
 include/linux/virtio_net.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
index fc9667176f23..3135dae031a4 100644
--- a/include/linux/virtio_net.h
+++ b/include/linux/virtio_net.h
@@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
 	inner_l3min = virtio_l3min(inner_isv6);
 	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
 
-	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
+	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
 	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
 	outer_th = le16_to_cpu(vhdr->outer_th_offset);
 	if (outer_th < outer_l3min ||
-- 
2.43.0

