Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014823;
	b=b8aNDvaGrk9Aea6cU1ow1JtZ9otODWwZkfGLIpN2rN/oOYhRNAyqidzpBs6oI16YZS5d
	 oCkqrz9YB1fdZ0Ke/u7lE/wP5IDI0eSvfNkXYxVJMk9R3lJX3Db9yeal/ezVSWQxTrzEz
	 xhLN4MgObF/2FP+91B2EDwzqwNkLWvr88ZJvwtBqbae5Q47bTezGTlYvcMf4BTnJVzwxn
	 bAzvgxNVNFvjqEBYLA1/3JipN0PCoPTDV3LuYm12PhDIPQkpp+sJrLIzYuOaLjKfM8Dj/
	 qYPMZMk5SACK+KP4yk9qry93KU5zv3mjhJoKQrqNcGadCyT8Z8yfSqqUIOyNdEjotsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014823;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Mn4EsASTGNrINynZWda3+WqX59/pQnwl1F3/TSM2YLY=;
	b=VFzBNlfZMZNpB284j4EQBsMhGotsg2kQLCsEVVMxaozB0f/vM19Imsv6Q1axCQmcL+MU
	 hbQcoi5TLERzundJKTQOOKNmQGEKy8fmjPCPNM9sIBUXMqFqhIDEed26OnOFWDm4DYViS
	 9CSQo4Ysp1sUwGCfw/1RPbphnylsitmyWebODeFDCFhbIdOgYx3IraQW2AclSGgAe8ZvM
	 AadRBgnELk09rlVcGsevwDjvs0d6tl7a/e/hbtqxOzI8oPykNTm0n1o+tAUzHQrVVgacb
	 aBlNEvWa/Qq4q7zCM8lXqw2q4QzZPL/qc83LsEPTXnekZSqOcnKimOq0ck7UywsTZxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinsec.com.cn;
	spf=pass smtp.mailfrom=kylinsec.com.cn;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BD5606A339
	for <virtualization@lists.linux.dev>; Mon, 30 Nov 2026 05:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BD5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinsec.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinsec.com.cn
X-QQ-mid: esmtpsz18t1796014786td5f7c71a
X-QQ-Originating-IP: NyIisHVX/PY09TgIt9BhMuLfk1wss8oEA5pTAPAlWgE=
Received: from kylinsec-189.localdomain ( [175.0.188.152])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 30 Nov 2026 12:59:44 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 2374094818102076476
From: Hu Xinyao <huxinyao@kylinsec.com.cn>
To: Stefan Hajnoczi <stefanha@redhat.com>,
	Stefano Garzarella <sgarzare@redhat.com>
Cc: Bobby Eshleman <bobbyeshleman@meta.com>,
	Michael S. Tsirkin <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Eugenio Perez <eperezma@redhat.com>,
	David S. Miller <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] vsock/virtio: Fix sock leak on close_timeout race with
 peer close
Date: Mon, 30 Nov 2026 13:59:42 +0900
Message-ID: <580BB20747AD7900+1796014782.205252-1-huxinyao@kylinsec.com.cn>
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
X-Mailer: git-send-email-compatible/1.0
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:kylinsec.com.cn:qybglogicsvrgz:qybglogicsvrgz5b-2
X-QQ-XMAILINFO: N6Rj/Qr4APun9YWN3mh6xxVwKlJTyL2cW71jZyexNh5ux5DrRtRl1yKB
	+pa0tPFTC23CZdBI9M3Qg0EXHBePLygo4WKysHXpW/mt6z3Ii+hdbaR27Wix7E8XKIngOjz
	S3nVH39lCxALsJCXlug45oG42N857xvQDkJjIz30zWbHc4kbxg/RUGzwgLzqOeGqmf9TA4Y
	W44S+S2zY6cqQWbhsKZbqPGXNGwPs9JXxwut/qknuofeLQ0/IlzGVU6AiZ52g1c6j8Ivakg
	3klUySHZqHUOL3qIYmkWAwDpzmkyICpNhQ8OdoRsRl7EU8cQGW+3BQQQ9/QR/PoLBYoBEZn
	Mdx2zQaFri67g1ZpQDyTMoOPDERZ0A0Gm1fc0b+WyouynaET4D54cweynHHS3xDNDhnu+If
	yc7tkhWdI2wdZGwApVVBlvQWr2aENYHlvltQoKTxPDMsY0HixyX8cwdyxk4/UZ39eXNc+NR
	ZKYNdtpSINcXRm6wdpF/EdrQuZMkFFiy2TKqMyHLSpO5e0vFQmKQ0JHH8jYzNVNwIWf85O3
	7yF4lF61AJqmTS09MuAYxrArHeOdFn5qmcdi6DS42H84Q5gnXLGrexzYP+p2BaPoJeNdkFz
	TM7mkFkHbIFpUghBNabU4hzmmDYRnpqqWdUHZeH/UPnTfZQZTO7TpKgKqNXFdgRoL/mGzds
	WbiZI7PlFMKeufHis3lS9jJL5v77sosC31Hh6Wt6AXAzS4ZXVcrjEV52EW6fPWqx90L5urx
	uEGceEoezMeHc4bJoDD6tUI6ZljQV87AcJUg4olWhIqnZM4mOJofdDFqeCCWMknlMzyXvyt
	qBRT4TsfgxXxMAKH/AP3NXd3FK0C4x5cYMlr1OMceyr2Gt6qadrGnOTxLBTqaOSO2fOBYNJ
	5M89iFMrpOnJNHy3A7TSVf2bCN51HEquBk/tJD1OZB87R/AkYg77d9mQXJRnA7CWPCytPkK
	fIXL9f/N9L1mC9MABTHmACxrSfEoqEA4TWHrw3SxOYrusIEab4EfNuXv8SGlyS0OlPBhmeR
	veyHt/x1fVd7zcEAevzpOwemwHMlw=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

virtio_transport_close() takes a socket reference and schedules
vsk->close_work with vsk->close_work_scheduled set.

Once a worker dequeues close_work, WORK_STRUCT_PENDING_BIT is cleared
before virtio_transport_close_timeout() acquires lock_sock(sk). If a
peer RST or SHUTDOWN arrives while close_timeout is waiting for the
socket lock, virtio_transport_do_close(vsk, true) sets SOCK_DONE and
calls virtio_transport_cancel_close_work(vsk, true), where
cancel_delayed_work() returns false and skips releasing the close_work
socket reference and removing the socket.

When virtio_transport_close_timeout() then acquires lock_sock(sk), it
sees SOCK_DONE already set, skips virtio_transport_do_close(vsk, false),
and clears vsk->close_work_scheduled, permanently leaking the socket
reference (and on OP_RST, leaving the socket in the connected table).

Call virtio_transport_cancel_close_work(vsk, false) when SOCK_DONE is
already set so whichever side runs last completes the cleanup.

Found during a GLM-5.4-assisted code audit and verified manually against
mainline; compile-tested only (not triggered at runtime).

Fixes: 06a8fc78367d ("VSOCK: Introduce virtio_vsock_common.ko")
Cc: stable@vger.kernel.org
Signed-off-by: Hu Xinyao <huxinyao@kylinsec.com.cn>
---
 net/vmw_vsock/virtio_transport_common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 1e762a4..9dade6e 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1411,10 +1411,10 @@ static void virtio_transport_close_timeout(struct work_struct *work)
 		(void)virtio_transport_reset(vsk, NULL);
 
 		virtio_transport_do_close(vsk, false);
+	} else {
+		virtio_transport_cancel_close_work(vsk, false);
 	}
 
-	vsk->close_work_scheduled = false;
-
 	release_sock(sk);
 	sock_put(sk);
 }
-- 
2.43.0

