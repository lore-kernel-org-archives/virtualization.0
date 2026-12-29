Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505319;
	b=Xm3oPRjbWZFp1Ig+p2l/dUTLWzC3kFkqr8kvhj1iC88pcS1EZ3JtUo01VxtS2EW9xjt0
	 K2kg/ERqGWtX4Lc+oeO7lzLBz0p3y1aT1cW+Mp2TOT25YSNPX/VmZeSFZDIArJfveKp76
	 c/jHl5w+67XBX5WqSSHr4Z3Nbz2J6/4L5VN+y2mpvFCcs3kUL4q6XUE3hCTLFoxpE6SyH
	 AHfs+duiRI/S57ioRPMcGiYpMpCm6yKkCIrujW+hLvYgj2X70XGGh0JDjux7fD0Nrmwqw
	 Zn+R8WpmjtUSuh7aXLXDNB+pRgA8b6msb5GSR1Lgkp8LqMfMjxG/juNGDxY7w9PDePQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505319;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uNJwZ/AOAvdwQgWL5NQikDy+cCD8rUl4zcfS94lJ0i0=;
	b=E7PlO0IMc/uS6jvz1EbD9gYPSvXgxcdVwCwA2NeioJddBfK1MtnmSrbii0QBNYMlGxeO
	 VVkAIvr3Ie+yFhug7FU0bZkKMXdU9ozvJcBxFj8QlUbCPJMCGW6gJKQjclabD5PWeNl9u
	 cnKAhRXkuCmdTTqmX6YcXskIIUp43xWSPhds93g6aZlTO5srN4NLY5UAwCq5ojIKjMiY7
	 v7exV1+K+sg9j+g42VkX7aFC3qvsBvsYPMa4bHpJ5bFhmTkmyTZf6uxU4ehrAilzcJWNn
	 JvHqElGl5yfKyhsl1huWxgzBKDKAKftWDoE2b6BtUZXeYtZjdSMyQvD8r+mmpdZP2qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C6FF606A330
	for <virtualization@lists.linux.dev>; Tue, 29 Dec 2026 00:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C6FF606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 92801bf0032111f29a56ed5b684f684d-20261229
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:bb518c12-3c69-4f96-9940-71510d148fa8,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:88d3d88bbac776ba9c7a667625b70657,BulkI
	D:nil,BulkQuantity:0,SF:80|81|82|83|102|123|865|898,TC:nil,Content:0|15|50
	|99,EDM:-3,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:
	0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 92801bf0032111f29a56ed5b684f684d-20261229
X-User: zhaoguohan@kylinos.cn
Received: from ubuntu.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <zhaoguohan@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 433104317; Tue, 29 Dec 2026 08:48:32 +0800
From: zhaoguohan@kylinos.cn
To: zengwenzheng@ncti-gba.cn
Cc: eperezma@redhat.com,
	jasowangio@gmail.com,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	xuanzhuo@linux.alibaba.com,
	zhaoguohan@kylinos.cn
Subject: Re: [PATCH] tools/virtio: Track header dependencies for vhost_log_test
Date: Tue, 29 Dec 2026 08:48:28 +0800
Message-ID: <20261229004828.11829-1-zhaoguohan@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228070708.1672455-1-zengwenzheng@ncti-gba.cn>
References: <20261228070708.1672455-1-zengwenzheng@ncti-gba.cn>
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

The change looks correct to me.

Reviewed-by: Khan Zhao <zhaoguohan@kylinos.cn>

On Mon, 28 Dec 2026 15:07:08 +0800, zengwenzheng wrote:
>
> vhost_log_test overrides CFLAGS to avoid the virtio kernel shims.
> This also drops -MMD, so make leaves the binary unchanged after
> an update to drivers/vhost/test.h or the installed UAPI headers.
>
> Add -MMD to the target-specific flags so the existing dependency
> file handling picks up vhost_log_test.d.
>
> OpenAI Codex identified the issue, generated the change and commit
> message, and tested incremental builds with GNU make.
>
> Fixes: c74d1bd01a6a ("tools/virtio: add a vhost dirty log test")
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>
>
> ---
> tools/virtio/Makefile | 2 +-
> 1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/tools/virtio/Makefile b/tools/virtio/Makefile
> index a4af5140a1..8a3903850c 100644
> --- a/tools/virtio/Makefile
> +++ b/tools/virtio/Makefile
> @@ -6,7 +6,7 @@ vringh_test: vringh_test.o vringh.o virtio_ring.o
>  vhost_net_test: virtio_ring.o vhost_net_test.o
>  vhost_log_test: vhost_log_test.o
>  # This test uses only the userspace API, without the virtio kernel shims.
> -vhost_log_test vhost_log_test.o: CFLAGS = -g -O2 -Wall -Wextra -Werror -pthread -I../../usr/include
> +vhost_log_test vhost_log_test.o: CFLAGS = -g -O2 -Wall -Wextra -Werror -MMD -pthread -I../../usr/include
