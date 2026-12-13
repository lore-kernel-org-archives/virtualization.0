Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143820;
	b=yzdQcQcDGwl/oFMvUU1kyM7Pniuuoj58nkbd39rX/rqTpzz6jw1sVwgx3ejle8w+8VaB
	 w4AytXDBcrpXfYpX7fSzMxSianiLRLBht/ZC68DgdDley6ZkJe0/RywpYS8F04rFJ5I9H
	 5oKXvkYcLLXBzsIgbktWZSeVPZMQmoge9MTHdS3WnC5BHmEr9cFdRantW59rYH6+e2owd
	 ipOHRJejWZKuaPpZFO9D7ifJx2JhOSl2OrBpjNCvVnIYA+hAhKQpYOthi8V8EZlAgcWIA
	 CdcGaNBlFAzt5USatE9hZMp/iH0/+NekRLCk8hSEJZrAPefpMeMt1ipIhnjtB6a7coQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
	b=yeuDUib/8ci/xWVNJwbR49vnuue1B45CvrsHsVYdDJcIZxhnrBnl1M5yLjx0SCQzUBHE
	 bcwhiAJmq1f119SavBuEy73y2+ByeYXNP3zP1r6pfQeUSDq2RmJ/9GWHDTM7Pm0wUpoYv
	 q71CKHjdQSI5jTqLHPUboVItaA6lJczGI/bKjqK2ur5wVWngGT+aFhwU+TLj3Z4oHGyfS
	 6N9XPjfRHEhC+UC3zP3DDyQoDNOv1RJPXMgDHaPDKeIStjqRrQyRWAST1FqbvRhMkFx2s
	 /RX5wa8RzfsQ7XXZTcz8QaYvaUXc9PoCtoi3S2LoWyZupdJak+cdIV7zvkm6AHgWNvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVoQimfC;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 774C2606A327
	for <virtualization@lists.linux.dev>; Sun, 13 Dec 2026 06:37:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 774C2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wVoQimfC
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-84a248254f4so991972a34.0
        for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 22:37:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797143819; x=1797748619; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
        b=wVoQimfCUrN9shDGQv5ApZA0RhK/5d3+1xxnEmJk13xNpw3WgY1DgypJ/JcogrXJ/N
         FXcXbP2kreYuEsDLo7LFvjyaZthAg+RzM5Q7S1PrEMUI9TreUPTta3eonVElMS5srec5
         9T32Id17E2WRlyPrPnjpJMVreg9mH3aLMQeo1CA73AfGzwntq/r4OfgDzYGmctqTCb3g
         XNAMkvM3xO8YP8E6DzY0+YBzHGXz/yOOtFJGMkT4NpdviukgOnCNp6CuneM6eU3Za4M6
         BUB6o+5ptts0OkkYuiI5R0p4e22Vp2x+q0l7dFNcvXwqHWLFjINKj2H8dctoKluFgUtn
         8krA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143819; x=1797748619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hd9JFnUX+gpldHr/BA5KXI0CS0h3yMAegObTVK5wRAo=;
        b=QAkPW/wLadC/l5vjj8ITltr1GJ9cb/xkHi/N28aKPrJjgfqCWGVEkXgGfUzxq4tZql
         ZvVmk+kIzlYQRBZavZ+KKZlLgxQnxvYODDq/093a9chutMfvv5ihV70gxYaShKwitN+A
         EoWrDvFw+h6uVrGuqz8H8NSwSutmvf9WAfReAJJUwDK9MyA3eLeeOnzCelMPyz30Mjrg
         BOpf+WnZw85jb0D6TjHyXczKl3IDHF2nXly5DPbmfsqasZXJL8rVyPhuGciAdkL+tnZX
         FzSrsVJwMwmykMlnjBeysi9JlKTwcT9fKvJfcAeb7wa8Xlg4Y8t2RB3Un1QS6rekAg9Q
         YFhg==
X-Forwarded-Encrypted: i=1; AL+hErFhWr+J45wo+b8BL/Xo4RQckoU70IGg6Mb1E+60WjPCsan9GmbFzFTLNKwIANmUQxyDH+iFPhjitGIdurgteQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+PewuEqDpH21SA0lCuYGWFzt5yuHQgNeFQucoTySKZeEwTeRHk
	onZ7Ht2BOZrsMj5rL5piBbE59IrKN3BcnPBkE9mgMrkAAT3Oyt7Had8e
X-Gm-Gg: AZFdTZfMw8dX2ZDz5tqQx6K1ahqlSoQRYJg7J0ftIfwVR6N4udrg7nvTtDhzQAOVLuB
	4nu0JsJdtVWX1/lt/6xP97doXQHsZ1AyyNm0iZl++GzgCKtJ6vIXmfAcdTmvSIeoo5M3dQ5Mzm2
	8tayvxK6YaqLrWzjzfcbOQPOW7Wnw9R4/fxsfWEr6NMsnd1eyxZfH4a8m/y1n4oIdAnZg34/KGU
	Lz53Bphew5nVsVclvCMF3ldsCE5ikZCXcZ11R/IUVgftRH3Dlq8MPMCkZ393ZnaxlTz3wOoZaFS
	8un2jMfYDl1f0V9ypZNHc9034dVs46VGoWu3i5VP6dfnLm43o33/Gvymrr579RjeOERQnCYEr73
	61sZW5NSQqKMrhzfKh1dotKaZdp5hikCJLh8QZGhiMU9+Hm0sYwPizG8w6uvUaLmnHU6TzpBpMV
	2hJVkW0GVwHSVQfojHzYvvyjbCsySgOYgMTLcKEOnvmxUlephiBGpc74m9kQBMiFyGJ2zH44Hb3
	5lp1K33FjUeuNnKvQ+RGBjklS2EpSsEXJwbulv7mmmgKohe1PswPU9W9GmV9XnuMwcK3xCVvc45
	zat/I3cZpOyuIEIJQ8sGuEQFBtMXvHuJoqjmwOIBRHJHR1ZvQQthPHrkXUs+kVYhpCgn2vWYCWk
	/ywyZ5pddWzvwd4A1PTTMkIE3xKrH8JubbP+nJMxnog32XQqLcPSEfdZDNpBsdJZ4OB0=
X-Received: by 2002:a05:6830:2e06:b0:862:af57:78e with SMTP id 46e09a7af769-8646f6ba105mr5680252a34.6.1797143819367;
        Sat, 12 Dec 2026 22:36:59 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd67b79sm2982611a34.17.2026.12.12.22.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:36:59 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] gpio: virtio: use the virtqueue passed to the event callback
Date: Sun, 13 Dec 2026 06:36:56 +0000
Message-ID: <20261213063656.1523948-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
vdev->priv is already set.  A device that sends a used notification that
early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
to virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.

Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run this reproduction test.

Compile-tested only (W=1). QEMU has no virtio-gpio device of its own, and
with vhost-user-gpio the backend gets the rings only at DRIVER_OK, after
this window. The same problem in virtio-rng and 9p crashed the guest when
a test-only QEMU change sent a used notification before DRIVER_OK.

 drivers/gpio/gpio-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index 759d5cd0f62a..7a6b8f89d78f 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -400,7 +400,7 @@ static void virtio_gpio_event_vq(struct virtqueue *vq)
 	unsigned int len;
 
 	while (true) {
-		irq_line = virtqueue_get_buf(vgpio->event_vq, &len);
+		irq_line = virtqueue_get_buf(vq, &len);
 		if (!irq_line)
 			break;
 

base-commit: 09a36f3815fa2b8b490d085bd52abe1817fe9b25
prerequisite-patch-id: 640a8ecb80e9f0b97e932e872245fe9c16bbfc40
prerequisite-patch-id: 016f14204e4b6b3f4aaa0d3f4085e271ad7c133d
prerequisite-patch-id: 139db41572727219f1a4125ee6e454da0865b04a
-- 
2.56.1

