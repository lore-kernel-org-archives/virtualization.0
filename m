Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798241968;
	b=JPvcVHkUKi/oHd/1fjR7Hdpl9RSgPggD4ii4HFgIlPKzLprcURE1pI+uRCbYJSmd7+i+
	 uh1e0BudUdm8/bVhy+YMmNedAJkZ64zKoD5c21TMZi79EVZAsfH1xWeVxLfKW+iHitOzM
	 UXmrW+ebn8HWs7u8JUxA80S3lFI5lS3tmObxQ+rEAa70tkC0VPwfXONCbKXg6odAhGO2s
	 oY8rolJp96j+UBGu5T7sdA7G5OAAs8TtkPrcyTXyYSV9I0aXuRw1N1RYLWnl+3YgREF/f
	 ds1YNa7AP9W4bCXaqb4NRVtg5oLb5tyCk4D+HhZWhhIvTyhXfirhRrvU//JaMFcDULw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798241968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
	b=s/RDEPDs9ajoNAJ4jbTOWiI5ds8EJtJWjflT9TW32+hkWWCGznDGCJWsTinZEl3zKhOQ
	 rjtmoUAwKo3jY+nBRsAaK4UnuiIjX5SRjYQB3QWmDrqwDyCP3hvRxzj9HXoLYP6c7cnod
	 1Guc4FH5sa8WPcLHvb3D8wkA0BrSTp+7rmx6G4wKyZYB2H/7e4Q+eVzQEQjIaB5jFJS32
	 sD9otvBZGWMfKxNDOelUmGfT9gsmXPW7daffaBcRt8fs1omq9Xcq/bM5SXdie+26IIzxz
	 uPZxIt0+CL4uSrYNRE0WHO+Q601C3weDuRtGNNvVzXCgGetRabNy5LI8pfAv5mCPMVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=W+ZbBrwx;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72707606A320
	for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 23:39:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72707606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=W+ZbBrwx
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c71ef500aso302509585a.2
        for <virtualization@lists.linux.dev>; Fri, 25 Dec 2026 15:39:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798241966; x=1798846766; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
        b=W+ZbBrwxILhpv2Kr4N6N+D39un+ABDqYljHFEftYhW8zpzafytVhZ5X/tVddc74Lgz
         OmD4o5PmdVtHg2v8LpiGc3m86nq9kpZsun2QKvgb4GqyFuQT3F9Ug9I57hHVPo2mI92B
         mjTewiTGeQCOs2ONQ+woicLL/+JbHkmPWNpduPzg/c0x0q5KL25qaqnPqkmknOBh1Ymk
         Pof2w/WPG1oQNbIbjdy62V2lBQBwcmNX4W7njsWw+P9yybGlyD3wdd707/jke4rkdyJd
         WmEAVxHDN0c209FBkJviU1N4CSQWlER1wyYJIRX8pbvOEC61uwstwIwIQU6CPl/3uilO
         5OMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798241966; x=1798846766;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HgL9hUzl7H5ZoBaV95gErolebfQvZPpMQ8C+bZ50cBA=;
        b=KN2jLUzxXAhThabWphxAgDwgkXQBmpzX6X/o1lhZ6tavKD9ihYz4ST0LFKy7MCunUw
         s3SQn5TpIPkhoO1Pcv19lpn8A8eUxQr2QhVYqq3vUnemBQoOo7j5+CQM7JjOtfBxXztj
         zVOxRKNTizBfktlq5xc62v5VMLSb8Zldy1BSmd2x0mm9y+Ev6DttGN85ooV9e0lqg+hB
         csAissruVo2XZNzv+/iGqFKDDn/fgrJSEUWge0Rn1y6kyjg1moBXgBxdujPT6f9CUdFI
         4Os0vmwTcRBfwJ/HUT670U6aLHsUIbvj6ByyDxy165wSn1ZpmnKKVCHLvdL0G0uep/+/
         GQXg==
X-Forwarded-Encrypted: i=1; AL+hErFFzIXagZaofXZh0BsinbuTrJfEkeVjtcjqQ13CKtZ3axDr7XUTY7ovofWD9NcjjQcZ4AsHDO5lcXZ9BVAeog==@lists.linux.dev
X-Gm-Message-State: AB4q+uEvl9pcKwfHEKa2pM9zkXsMctq6XiJOVdNyfZKHlBWfpOvo/bo8
	jJukVQ7a0lauURdWwmMW4g5QwR2686lf78q6gBnsm2L3H8XZA30TTTJ0ngqvAOUjJHg=
X-Gm-Gg: AZFdTZf7vRayLvG8WWg++3VutKamtwSrNpe9Tk2Exo3Fs6w8JclhLt+syvW3UzdVMrr
	FYYE3jxRYueRz6Kw6Ly2cNmZsv9rKDS0XxdaRYXEQ9GJI979sb8axVtXv1aGOFCpjq+oCy06mSs
	L0BKcv+zm3ykelrtk50CfhD635YyJgvmmzMW9gr7oowHHDRzy8wcdk8JbCfYDeDLeyM2Y2jiBYI
	A9JzOsOFP8GI/wI3iY7qN1iQK4fdQWuBX0CF0en6zTsYiGhEipNJcOTFDLlAg/W2HQzRtLb49KX
	fXqq6hoeIL93Q5vvUdbGoqqNQbRZDNFFWDOo1bpi44nybzruU8Wc5htvySp3xdwIdpYgclYPIys
	fVlXwD8vCRsHQg0gdXmWo1zjQ9Y//2IFuf3rZ9LfidvMvF8j1ZBGiESWhHbboKfXRaOcKQzWRqv
	Ndl1YShIiEOZmNc/CO5IP4VjCpD3q+QVABRfMySXTgyeOhjX9ylflX2537SIihtnfiUqps34UeC
	/9cNf+1oAdGVNOc+piu/O+aEFrbe4eHVQ+JcY1aGMXYe8LMVTOO9jTYzN98fC880dB1VVlTElQ2
	2uAPOpPCUyHjqBzZwwSedyJfliOhE4a/ar0ATEb0mMEPkv8v73cAO3U6p+nv9kd+QH097TEEtO7
	w+VBUn603oQXaOMBiDFqNwfA=
X-Received: by 2002:a05:620a:aa01:b0:954:19b4:48c9 with SMTP id af79cd13be357-9562d278f5amr1902362485a.13.1798241965885;
        Fri, 25 Dec 2026 15:39:25 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:6ccf:d817:a75d:c8ae])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952b4454d0fsm1501255685a.22.2026.12.25.15.39.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 15:39:25 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: kvm@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Konstantin Shkolnyy <kshk@linux.ibm.com>
Subject: [PATCH v2 1/2] vhost: log all IOTLB segments of used-ring writes
Date: Fri, 25 Dec 2026 18:39:23 -0500
Message-ID: <20261225233924.76890-1-bugs@stellman-greene.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

With a device IOTLB, log_used() stores the segment count from
translate_desc() in ret and then reuses ret for each log_write_hva()
result. The first successful call sets ret to 0 and ends the loop, so
when dirty logging is on and a used-ring write spans more than one
device-IOTLB mapping, only the first segment is marked in the dirty log.

Keep the segment count in a separate variable.

The issue was found by Claude Opus 5.5, Claude Sonnet 5.5 and Claude
Haiku 5.5 running Quality Playbook, an LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.5; I reviewed both of them.

Fixes: cc5e71075947 ("vhost: log dirty page correctly")
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Reviewed-by: Konstantin Shkolnyy <kshk@linux.ibm.com>
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: add the test Eugenio asked for as patch 2; this patch's code is unchanged.
v1: https://lore.kernel.org/r/20261211142519.94248-1-bugs@stellman-greene.com

Tested with patch 2 on mainline a79543c10b20 in arm64 QEMU/HVF with
KASAN: the split case failed without this patch and passed with it.

 drivers/vhost/vhost.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
index 241a2e2a6e24..2fa4e8a46a41 100644
--- a/drivers/vhost/vhost.c
+++ b/drivers/vhost/vhost.c
@@ -2625,17 +2625,17 @@ static int log_write_hva(struct vhost_virtqueue *vq, u64 hva, u64 len)
 static int log_used(struct vhost_virtqueue *vq, u64 used_offset, u64 len)
 {
 	struct iovec *iov = vq->log_iov;
-	int i, ret;
+	int i, n, ret;
 
 	if (!vq->iotlb)
 		return log_write(vq->log_base, vq->log_addr + used_offset, len);
 
-	ret = translate_desc(vq, (uintptr_t)vq->used + used_offset,
-			     len, iov, 64, VHOST_ACCESS_WO);
-	if (ret < 0)
-		return ret;
+	n = translate_desc(vq, (uintptr_t)vq->used + used_offset,
+			   len, iov, 64, VHOST_ACCESS_WO);
+	if (n < 0)
+		return n;
 
-	for (i = 0; i < ret; i++) {
+	for (i = 0; i < n; i++) {
 		ret = log_write_hva(vq,	(uintptr_t)iov[i].iov_base,
 				    iov[i].iov_len);
 		if (ret)
-- 
2.53.0

