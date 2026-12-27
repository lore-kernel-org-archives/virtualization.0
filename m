Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798402200;
	b=NiuyIQOycQ9LcALEJ1eoALZaFtjyms1VMtBh210ihq9/Ue0ANvGDG6Z2XRcP+SNCM2yW
	 GuuC2iWAaMugjl1Pdbxl+2v9cXpz//vQ1S5K7U/vSE2krNCKH889KVZ4bXaocC5O4cvEo
	 vmS7AX73QvWymO7VNLsO7pjJxoaCe2v3ghRU3bFIBkIQl2WoOFs80zLIhQLhYoYTz7lPk
	 POtFPL10GwFh8GiaL9CrUdHIyJ/oEDxDVg4gCk6OW3oMrM2LB/4pssJdnqgIGm5UX2/T1
	 TFT1NmMDbQI9t2A0W5+oR926Kouwl6I1vjaN4dJYNRNPTOJWGvpeDgH776X9f6eG+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798402200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
	b=RssSv9rLmWrmaqbwkS8uxuVbgHX6olMuaHYNNiW4WI5yYhY/r77cfGqqP4r8bd42lSUP
	 hexF+GZIcqOZUu3DgpIhWN5Ql55HbFrcvk8gmDHn9npDmJPNwCeRlAq5wf4rP1U/9EsDk
	 tkbAWvE80uvFdSyiJm+mkAOceZHCF8aaAuH8TDvwC8Zqr5FcmJ76nQ01fR/KvoX8S35nc
	 hzBJfdj7jGo/HbH72ygYPHH1O5gPyHRYaM3lv0lnI/UHo1bNh3Y8YC+rtmLNB7Xknkoln
	 WFfY8v44D7UWKsCHfhgrxgnoTdj0KCaIO50CsxBGzyR6H9jpX04sbpGSvitVyOQMPow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=TAg52QKU;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5C5E606A31A
	for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 20:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5C5E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=TAg52QKU
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9264bb8f4d1so36451256d6.2
        for <virtualization@lists.linux.dev>; Sun, 27 Dec 2026 12:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798402198; x=1799006998; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
        b=TAg52QKUYxFQLcRwnqGXipRt9sVQceRs7R1RlEISHMFi4/WEnk9gzbzoPZq9OGVVdY
         nVBhzuWSreQsRZ4gJyeknpmfz/bNVWO3oRMCTSTYiBSJsSWzodjZHKalXsNCSknW9zOp
         Lwkt22w/+IV8leOW+ex8ITfaKTQEdU2OX3jvAqoTk28Wc4MYmNDRuHYYt5cPsqEil+ik
         M4vRdqiY+HZ7GvfPP3NYpAEXCS/PHojWc6FrryHgMjmuKZKuBTWoVYLMwSApHf/bSo/v
         jg1S3YRXFsb57rn4UEWO3KHmTPhAN9p3tPQIee8vuMST1CEHb/Wr3JQG2inZcMeT4+tG
         4EVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798402198; x=1799006998;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ouXiAxTbqjtatEQMX5tgppXpUNxVVpwzNPHV4BRoBQo=;
        b=e16uRqEc8ZhA71ymmfmq6hp2BJDyPxWgkXaCxW+LoiRM+dmMaPJty9r4yHMhI+QouZ
         1CpH6pvefNOxnDTfb4QrIyODMF/cDJhMgxmr1bfVLt9BdHXYry0Wh5D+7q96BYxsZUMc
         vhWt5u1WW65N3vxpbUXHFWcggHFbeadYnaP/DPW4xce+d9Eds1q1fOp67cngm3pL/bZ/
         NgluJBmEauWaYKRSw5lNVJ/+9k6GZVrbdwry8UOnUXuyD9snYgO06h6bvJLXWE7WjfyQ
         A8iaGDmFp3OYNi3WnjdJK9uYvlpMwPpRJ07SxWpzd6EZJLe0cgdnpdHNUMyZs9z+qDXm
         CeXg==
X-Forwarded-Encrypted: i=1; AL+hErHcDdMtuAZDT0VxLYcpcRWQTEgRG/9jom4LReupMHosIMuWgapeEeA8V/qEtrRLvcNnAZEtzbRBBTFY8F1DiQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHMNwkOHEmr/ORyRTcjO490A7+NSR1dge4d+N2QYqlZ36oM0xAK
	GmgPw/Wrf8Q5VQqaeWMdb7bkvZW4j78MivTnF/efNEFYR+THMCEk/y+cSRX2tH4ATFQ=
X-Gm-Gg: AZFdTZcRtjWTvtflbBFBkuCUxyxmcIvNxYDRbnUjPRhF5zFMsKZ9CPFNNgGBn5Ostxf
	dGV6MJenXtt9WI5Xbg5KOnBanCWREg8SB5TOxfoCyQUguJRyvUfPL7CMqpihcm1CFekcbjlA+it
	CUkfx+m9RD4dsHeCJYscaN6nC90Vgo7lkMnNUXGzUnsRjD6gP7RqkWb03+PizNvV6ZAAJCf2NFE
	mp0cEZDtkLYgB46tBJ6/JPAX57jCTky5H1xXr3Sf8f5NJUlW2RZYFuBeeGQxxlZkL0BqNdq0zej
	5HsQ+cioJNBcGHvTXSTvM36I8d0oL91j+BzeyUXPvJj2ze+6s7roytvJWX8Sj5KLia97UEqBibf
	YfrCqjZkWh2mfeg/BtgbspwQ5cKTy1HMi14OO7dHd4zfrICGgjNseN980+2gEPCNwI2ZjlM8T0f
	r0xnO5ZGAaL+lP8SYq3Sctt52A3I0y4BcyvrlutPVh/QpDyZRfzuEyFaesVDmDZqk496nj3i8BB
	8KpSzJM/EazV7LDRvocYlL7yDE7UvVlRxNnYqq1v0FvxiCNod7ifv5j5JMSvX/N8eVn6J8Aj+fY
	CE2P4Z6uzrbLBYbRFEc0u4GHF+ZTNHLg7Q9B17y2+Yj0TCI7qz5w0Ipaag7UoliyxHLuGPVyjLa
	vkA/f90AY/uBU4lTGBjLz7Q==
X-Received: by 2002:a05:6214:4689:b0:924:95a3:834a with SMTP id 6a1803df08f44-9249fda5df4mr350862966d6.32.1798402198564;
        Sun, 27 Dec 2026 12:09:58 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:604c:cacf:e580:f13])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm218011386d6.8.2026.12.27.12.09.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:09:58 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>,
	kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] vhost: reject NEXT on indirect descriptors
Date: Sun, 27 Dec 2026 15:09:56 -0500
Message-ID: <20261227200956.8732-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

vhost_get_vq_desc_n() follows NEXT on a descriptor that also has INDIRECT
set, so one request can use as many indirect tables as the ring has
entries. get_indirect() walks up to 65536 descriptors in each table and
starts counting again for the next one, so one request can walk up to the
ring size times 65536 descriptors.

A guest can use that to make one request take a long time. I measured it
with a user process driving /dev/vhost-net in place of a guest. With a TX
ring of 32768 entries, the most vhost accepts, one request took 16 to 23
seconds. With 256 entries, QEMU's TX limit for a tap backend, it took 0.19
seconds. The vhost worker can be preempted and I didn't see a soft lockup,
but the worker does nothing else until the walk ends.

Fail the request if a descriptor has both flags set. The virtio spec says
a driver must not set both, and Linux's virtio_ring doesn't. A driver that
does set both works with vhost today. With this patch vhost reports an
error and the request never completes.

The issue was found by Claude Opus 5.5 and Claude Sonnet 5.5 running
Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
Claude Opus 5.6; I reviewed both of them.

Fixes: 3a4d5c94e959 ("vhost_net: a kernel-level virtio server")
Suggested-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: rewrite the changelog to answer Michael's questions. No code change.
v2 said it was tested with preempt=none. That was wrong: this arm64
kernel doesn't support preempt=none and used full preemption.
v2: reject INDIRECT|NEXT, as Stjepan Poljak and the Sashiko review
suggested, since v1's entry count could be bypassed.

Tested on mainline a3e4404bbb72 in arm64 QEMU, without KASAN and with
full preemption. With this patch the same requests fail in under 0.1 ms.

A reproducer for the long walk is available on request.

v2: https://lore.kernel.org/r/20261225170133.6282-1-bugs@stellman-greene.com
v1: https://lore.kernel.org/r/20261211142516.94046-1-bugs@stellman-greene.com

 drivers/vhost/vhost.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index a00151932e4e..bf2f0e8e155f 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -3012,6 +3012,10 @@ int vhost_get_vq_desc_n(struct vhost_virtqueue *vq,
 			return -EFAULT;
 		}
 		if (desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_INDIRECT)) {
+			if (unlikely(desc.flags & cpu_to_vhost16(vq, VRING_DESC_F_NEXT))) {
+				vq_err(vq, "Indirect descriptor has NEXT flag: idx %d\n", i);
+				return -EINVAL;
+			}
 			ret = get_indirect(vq, iov, iov_size,
 					   out_num, in_num,
 					   log, log_num, &desc);
-- 
2.53.0

